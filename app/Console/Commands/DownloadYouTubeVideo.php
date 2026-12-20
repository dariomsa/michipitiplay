<?php

namespace App\Console\Commands;

use App\Models\Video;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Storage;
use Symfony\Component\Process\Process;
use Throwable;

class DownloadYouTubeVideo extends Command
{
    protected $signature = 'play:download-video
                            {video_id? : ID interno de la tabla videos}
                            {--all : Descarga todos los videos que todavía no tienen archivo local}
                            {--force : Vuelve a descargar aunque ya exista un archivo local}
                            {--dry-run : Solo muestra los videos que se descargarían}';

    protected $description = 'Descarga videos de YouTube por el ID de la tabla videos usando yt-dlp';

    public function handle(): int
    {
        $videoId = $this->argument('video_id');
        if (! $videoId && ! $this->option('all')) {
            $this->error('Indica el ID interno de videos o utiliza --all.');
            $this->line('Ejemplo: php artisan play:download-video 123');
            return self::INVALID;
        }

        if ($videoId && ! ctype_digit((string) $videoId)) {
            $this->error('video_id debe ser el ID numérico interno de la tabla videos.');
            return self::INVALID;
        }

        $videos = $videoId
            ? Video::whereKey((int) $videoId)->get()
            : Video::query()->orderBy('id')->get();

        if ($videos->isEmpty()) {
            $this->error($videoId ? "No existe el video interno {$videoId}." : 'No hay videos en el catálogo.');
            return self::FAILURE;
        }

        $binary = (string) config('services.yt_dlp.binary', 'yt-dlp');
        $binaryPath = $this->resolveBinary($binary);
        if (! $binaryPath && ! $this->option('dry-run')) {
            $this->error("No se encontró yt-dlp. Instálalo o configura YTDLP_BIN en .env.");
            $this->line('Ejemplo Debian/Ubuntu: python3 -m pip install -U yt-dlp');
            return self::FAILURE;
        }

        $disk = Storage::disk('local');
        $directory = 'videos';
        $disk->makeDirectory($directory);
        $root = $disk->path($directory);
        $force = (bool) $this->option('force');
        $downloaded = $skipped = $failed = 0;

        foreach ($videos as $video) {
            $existing = $this->existingFile($root, $video->youtube_id);
            if (! $force && ($video->media_status === 'available' || $existing)) {
                $this->line("Omitido #{$video->id} {$video->youtube_id}: ya tiene archivo local.");
                $skipped++;
                continue;
            }

            $this->line("Descargaría #{$video->id} {$video->youtube_id} · {$video->title()}");
            if ($this->option('dry-run')) continue;

            try {
                $this->download($video, $binaryPath, $root, $directory, $force);
                $downloaded++;
            } catch (Throwable $exception) {
                $video->update([
                    'media_status' => 'error',
                    'media_error' => mb_substr($exception->getMessage(), 0, 4000),
                    'media_synced_at' => null,
                ]);
                $this->error("Error #{$video->id} {$video->youtube_id}: {$exception->getMessage()}");
                $failed++;
            }
        }

        $this->newLine();
        $this->info("Descarga terminada: {$downloaded} descargados, {$skipped} omitidos, {$failed} errores.");
        return $failed > 0 ? self::FAILURE : self::SUCCESS;
    }

    private function download(Video $video, string $binary, string $root, string $directory, bool $force): void
    {
        $video->update(['media_status' => 'syncing', 'media_error' => null]);

        // El proceso corre desde la raíz del proyecto; usar ruta absoluta evita
        // que yt-dlp cree accidentalmente una carpeta /var/www/youtube/videos.
        $output = $root . '/%(id)s.%(ext)s';
        $args = [
            $binary,
            '--no-playlist',
            '--newline',
            '--no-warnings',
            '--restrict-filenames',
            '--js-runtimes', (string) config('services.yt_dlp.js_runtime', 'node'),
            '--remote-components', (string) config('services.yt_dlp.remote_components', 'ejs:github'),
            '--extractor-args', 'youtube:player_client=' . (string) config('services.yt_dlp.player_client', 'web_embedded'),
            '--format', (string) config('services.yt_dlp.format', 'bestvideo+bestaudio/best'),
            '--merge-output-format', 'mp4',
            '--recode-video', 'mp4',
            '--output', $output,
        ];
        if ($force) $args[] = '--force-overwrites';
        $args[] = 'https://www.youtube.com/watch?v=' . $video->youtube_id;

        $process = new Process($args, base_path(), null, null, null);
        $process->setTimeout((int) config('services.yt_dlp.timeout', 21600));
        $process->run(function (string $type, string $buffer): void {
            if ($type === Process::ERR) $this->output->write($buffer);
        });

        if (! $process->isSuccessful()) {
            $error = trim($process->getErrorOutput() ?: $process->getOutput());
            throw new \RuntimeException('yt-dlp finalizó con código ' . $process->getExitCode() . ($error ? ': ' . mb_substr($error, -1000) : '.'));
        }

        $path = $this->existingFile($root, $video->youtube_id);
        if (! $path) throw new \RuntimeException('yt-dlp terminó sin generar el archivo esperado.');

        $relative = $directory . '/' . basename($path);
        $video->update([
            'media_status' => 'available',
            'media_path' => $relative,
            'media_synced_at' => now(),
            'media_error' => null,
        ]);
        $this->info("Descargado: {$relative}");
    }

    private function existingFile(string $root, string $youtubeId): ?string
    {
        foreach (glob($root . '/' . $youtubeId . '.*') ?: [] as $path) {
            if (is_file($path) && in_array(strtolower(pathinfo($path, PATHINFO_EXTENSION)), ['mp4', 'mkv', 'webm', 'mov'], true)) {
                return $path;
            }
        }
        return null;
    }

    private function resolveBinary(string $binary): ?string
    {
        if (is_file($binary) && is_executable($binary)) return $binary;
        $process = Process::fromShellCommandline('command -v ' . escapeshellarg($binary));
        $exitCode = $process->run();
        $path = trim($process->getOutput());
        return $exitCode === 0 && $path !== '' ? $path : null;
    }
}
