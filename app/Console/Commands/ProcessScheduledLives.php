<?php

namespace App\Console\Commands;

use App\Models\ActivityLog;
use App\Models\LiveRun;
use App\Services\LiveRunService;
use Illuminate\Console\Command;

class ProcessScheduledLives extends Command
{
    protected $signature = 'play:process-scheduled-lives';
    protected $description = 'Inicia la parrilla Live programada y finaliza la emisión activa anterior';

    public function handle(LiveRunService $live): int
    {
        $runs = LiveRun::where('status', 'prepared')
            ->whereNotNull('scheduled_start_at')
            ->where('scheduled_start_at', '<=', now())
            ->orderBy('scheduled_start_at')
            ->get();

        foreach ($runs as $run) {
            $activeRuns = LiveRun::whereIn('status', ['checking', 'streaming', 'paused'])
                ->where('id', '!=', $run->id)
                ->get();
            foreach ($activeRuns as $active) {
                try {
                    $live->finalize($active);
                    ActivityLog::create(['action' => 'Live finalizado automáticamente', 'detail' => ($active->title ?: 'Emisión anterior') . ' reemplazado por ' . ($run->title ?: 'parrilla programada'), 'subject_type' => LiveRun::class, 'subject_id' => $active->id]);
                } catch (\Throwable $exception) {
                    $active->update(['status' => 'error', 'error' => 'No fue posible finalizar automáticamente la emisión anterior.']);
                    $this->error($exception->getMessage());
                    return self::FAILURE;
                }
            }

            try {
                $live->start($run->fresh());
                ActivityLog::create(['action' => 'Live iniciado automáticamente', 'detail' => $run->title ?: 'Parrilla programada', 'subject_type' => LiveRun::class, 'subject_id' => $run->id]);
                $this->info('Live iniciado: ' . $run->id);
            } catch (\Throwable $exception) {
                $run->update(['status' => 'error', 'error' => 'No fue posible iniciar automáticamente la parrilla.']);
                $this->error($exception->getMessage());
                return self::FAILURE;
            }
        }

        LiveRun::whereIn('status', ['checking', 'streaming'])->get()->each(function (LiveRun $run) use ($live): void {
            try {
                $live->reconcile($run);
            } catch (\Throwable $exception) {
                $this->error($exception->getMessage());
            }
        });

        return self::SUCCESS;
    }
}
