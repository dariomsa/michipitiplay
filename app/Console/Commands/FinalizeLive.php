<?php

namespace App\Console\Commands;

use App\Models\ActivityLog;
use App\Models\LiveRun;
use App\Services\LiveRunService;
use Illuminate\Console\Command;

class FinalizeLive extends Command
{
    protected $signature = 'play:finalize-live {run : ID de la ejecución Live}';
    protected $description = 'Detiene FFmpeg y finaliza de forma segura una emisión Live específica';

    public function handle(LiveRunService $live): int
    {
        $run = LiveRun::find((int) $this->argument('run'));
        if (! $run) {
            $this->error('No existe la ejecución Live indicada.');
            return self::FAILURE;
        }

        if (in_array($run->status, ['finalized', 'stopped'], true)) {
            $this->info('La ejecución ya está finalizada.');
            return self::SUCCESS;
        }

        try {
            $live->finalize($run);
            ActivityLog::create(['action' => 'Live finalizado desde consola', 'detail' => 'Ejecución ' . $run->id, 'subject_type' => LiveRun::class, 'subject_id' => $run->id]);
            $this->info('Ejecución Live ' . $run->id . ' finalizada correctamente.');
            return self::SUCCESS;
        } catch (\Throwable $exception) {
            $this->error('No fue posible finalizar la ejecución: ' . $exception->getMessage());
            return self::FAILURE;
        }
    }
}
