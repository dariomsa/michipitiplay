<?php

namespace App\Console\Commands;

use App\Models\EditorialFamily;
use App\Models\Video;
use App\Models\VideoImport;
use App\Models\VideoReview;
use App\Models\YouTubeConnection;
use App\Services\YouTubeService;
use Illuminate\Console\Command;
use Illuminate\Support\Str;
use Throwable;

class ImportYouTubeCatalog extends Command
{
    protected $signature = 'play:import-youtube-catalog {file : CSV con columnas youtube_id y familia}';
    protected $description = 'Importa un catálogo de videos de YouTube y consulta sus metadatos';

    public function handle(YouTubeService $youtube): int
    {
        $file = (string) $this->argument('file');
        if (! is_file($file) || ! is_readable($file)) {
            $this->error("No se puede leer el archivo: {$file}");
            return self::FAILURE;
        }

        $connection = YouTubeConnection::query()->latest('id')->first();
        if (! $connection) {
            $this->error('No existe una conexión de YouTube. Conecta primero la cuenta del canal.');
            return self::FAILURE;
        }
        $youtube->setConnection($connection);

        $handle = fopen($file, 'rb');
        $headerRow = fgetcsv($handle);
        $headers = array_map(fn ($value) => Str::lower(Str::ascii(trim((string) $value))), $headerRow ?: []);
        $idColumn = array_search('youtube_id', $headers, true);
        $familyColumn = array_search('familia', $headers, true);
        if ($idColumn === false || $familyColumn === false) {
            fclose($handle);
            $this->error('El CSV debe tener las columnas youtube_id y familia.');
            return self::FAILURE;
        }

        $import = VideoImport::create([
            'kind' => 'youtube_catalog',
            'original_filename' => basename($file),
        ]);
        $processed = $created = $updated = $failed = 0;

        while (($row = fgetcsv($handle)) !== false) {
            $id = trim((string) ($row[$idColumn] ?? ''));
            $family = trim((string) ($row[$familyColumn] ?? ''));
            if ($id === '' && $family === '') continue;
            $processed++;

            if (! preg_match('/^[A-Za-z0-9_-]{11}$/', $id) || $family === '') {
                $failed++;
                $this->warn("Fila {$processed}: ID o familia inválidos.");
                continue;
            }

            try {
                $metadata = $youtube->videoMetadata($id);
                if (! $metadata) {
                    $failed++;
                    $this->warn("{$id}: YouTube no devolvió el video.");
                    continue;
                }

                $video = Video::firstOrNew(['youtube_id' => $id]);
                $wasExisting = $video->exists;
                $video->fill(array_merge($metadata, [
                    'family' => $family,
                    'original_url' => 'https://www.youtube.com/watch?v=' . $id,
                    'video_import_id' => $import->id,
                ]));
                $video->save();

                foreach (['web', 'live'] as $mode) {
                    VideoReview::firstOrCreate(['video_id' => $video->id, 'mode' => $mode]);
                }

                $wasExisting ? $updated++ : $created++;
                $this->line(($wasExisting ? 'Actualizado: ' : 'Creado: ') . $id . ' · ' . $family);
            } catch (Throwable $exception) {
                $failed++;
                $this->warn("{$id}: no se pudo importar (" . $exception->getMessage() . ').');
            }
        }
        fclose($handle);
        $import->update(['rows_count' => $created + $updated]);

        $this->newLine();
        $this->info("Importación terminada: {$created} creados, {$updated} actualizados, {$failed} errores de {$processed} filas.");
        return $failed > 0 ? self::FAILURE : self::SUCCESS;
    }
}
