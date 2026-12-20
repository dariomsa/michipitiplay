<?php

namespace App\Console\Commands;

use App\Models\LiveRun;
use App\Models\ScheduleSlot;
use App\Services\FfmpegService;
use Illuminate\Console\Command;

class RunLiveFfmpeg extends Command
{
    protected $signature = 'play:run-live {run : ID de la ejecución Live}';
    protected $description = 'Ejecuta FFmpeg en primer plano para una ejecución Live administrada por systemd';

    public function handle(FfmpegService $ffmpeg): int
    {
        $run = LiveRun::findOrFail((int) $this->argument('run'));
        $hasRunSlots = ScheduleSlot::where('live_run_id', $run->id)->exists();
        $slots = ScheduleSlot::with('video')->where('mode', 'live')->when($hasRunSlots, fn ($query) => $query->where('live_run_id', $run->id), fn ($query) => $query->whereNull('live_run_id'))->orderBy('starts_at')->get();
        $cortinillas = $run->cortinillas()->where('active', true)->where('approved_live', true)->get();
        $items = $run->items()->with(['video', 'cortinilla'])->get();
        if (! $run->broadcast_id || ! $run->stream_id) return $this->abortLive('La ejecución no tiene broadcast y stream asociados.');
        try {
            $run->update(['status' => 'checking']);
            $exitCode = $ffmpeg->runForeground($run, $slots, $cortinillas, $items);
            $run->refresh();
            if (in_array($run->status, ['paused', 'finalized'], true)) return self::SUCCESS;
            $run->update(['status' => $exitCode === 0 ? 'stopped' : 'error', 'error' => $exitCode === 0 ? null : 'FFmpeg terminó con código ' . $exitCode . '.']);
            return $exitCode;
        } catch (\Throwable $exception) {
            $run->update(['status' => 'error', 'error' => 'FFmpeg no pudo iniciar: ' . $exception->getMessage()]);
            $this->error($exception->getMessage());
            return self::FAILURE;
        }
    }

    private function abortLive(string $message): int
    {
        $this->error($message);
        return self::FAILURE;
    }
}
