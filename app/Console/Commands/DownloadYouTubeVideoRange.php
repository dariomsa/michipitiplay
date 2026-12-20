<?php

namespace App\Console\Commands;

use App\Models\Video;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Artisan;

class DownloadYouTubeVideoRange extends Command
{
    protected $signature = 'play:download-video-range
                            {from=100 : ID interno inicial de videos}
                            {to=197 : ID interno final de videos}
                            {--interval=600 : Segundos de espera entre descargas}';

    protected $description = 'Descarga videos de un rango, esperando entre cada descarga para reducir bloqueos';

    public function handle(): int
    {
        $from = (int) $this->argument('from');
        $to = (int) $this->argument('to');
        $interval = (int) $this->option('interval');

        if ($from < 1 || $to < $from) {
            $this->error('El rango de IDs no es válido.');
            return self::INVALID;
        }
        if ($interval < 0) {
            $this->error('El intervalo no puede ser negativo.');
            return self::INVALID;
        }

        $videos = Video::query()
            ->whereBetween('id', [$from, $to])
            ->orderBy('id')
            ->pluck('id');

        if ($videos->isEmpty()) {
            $this->error("No existen videos con ID entre {$from} y {$to}.");
            return self::FAILURE;
        }

        $this->info("Videos encontrados: {$videos->count()} · intervalo: {$interval} segundos.");
        $this->line('El proceso permanecerá activo hasta terminar. Puedes detenerlo con Ctrl+C.');

        $failed = 0;
        foreach ($videos as $position => $id) {
            $current = $position + 1;
            $this->newLine();
            $this->info("[{$current}/{$videos->count()}] Procesando video interno {$id}.");

            $exitCode = Artisan::call('play:download-video', ['video_id' => $id]);
            $output = Artisan::output();
            if ($output !== '') $this->output->write($output);
            if ($exitCode !== self::SUCCESS) $failed++;

            if ($current < $videos->count() && $interval > 0) {
                $this->line("Esperando {$interval} segundos antes del siguiente video...");
                sleep($interval);
            }
        }

        $this->newLine();
        $this->info("Proceso terminado: {$videos->count()} videos revisados, {$failed} con error.");
        return $failed > 0 ? self::FAILURE : self::SUCCESS;
    }
}
