<?php

namespace App\Services;

use App\Models\LiveRun;
use App\Models\ScheduleSlot;
use App\Models\YouTubeConnection;
use RuntimeException;

class LiveRunService
{
    public function __construct(private YouTubeService $youtube, private FfmpegService $ffmpeg) {}

    public function slots(LiveRun $run)
    {
        $hasRunSlots = ScheduleSlot::where('live_run_id', $run->id)->exists();
        return ScheduleSlot::with('video')->where('mode', 'live')
            ->when($hasRunSlots, fn ($query) => $query->where('live_run_id', $run->id), fn ($query) => $query->whereNull('live_run_id'))
            ->orderBy('starts_at')->get();
    }

    public function start(LiveRun $run): int
    {
        $this->selectConnection($run);
        if (! $run->broadcast_id) {
            $broadcast = $this->youtube->createPrivateBroadcast(
                $run->title ?: 'Michipiti Play · Prueba privada',
                ($run->scheduled_start_at ?: now()->addMinutes(2))->utc()->toIso8601String(),
                $run->description ?: 'Emisión creada desde Michipiti Play.'
            );
            $stream = $this->youtube->createStream('Michipiti Play · Stream privado');
            $this->youtube->bindBroadcast((string) $broadcast['id'], (string) $stream['id']);
            $ingestion = $stream['cdn']['ingestionInfo'] ?? [];
            $run->forceFill([
                'broadcast_id' => $broadcast['id'],
                'stream_id' => $stream['id'],
                'ingestion_address' => $ingestion['ingestionAddress'] ?? null,
                'stream_name' => $ingestion['streamName'] ?? null,
            ])->save();
        }

        if ($this->slots($run)->isEmpty()) throw new RuntimeException('No hay videos Live asociados a esta parrilla.');
        $pid = $this->ffmpeg->startPersistent($run->fresh());
        $run->update(['status' => 'checking', 'ffmpeg_pid' => $pid, 'started_at' => now(), 'error' => null, 'youtube_error' => null]);
        return $pid;
    }

    public function pause(LiveRun $run): void
    {
        $this->ffmpeg->stopPersistent($run);
        $run->update(['status' => 'paused', 'error' => null]);
    }

    public function finalize(LiveRun $run): void
    {
        $this->selectConnection($run);
        try {
            $this->ffmpeg->stopPersistent($run);
        } catch (RuntimeException) {
            // FFmpeg may already have stopped because the configured duration elapsed.
        }

        if ($run->broadcast_id) {
            $broadcast = $this->youtube->liveBroadcast($run->broadcast_id);
            $lifecycle = $broadcast['status']['lifeCycleStatus'] ?? null;
            if ($lifecycle && ! in_array($lifecycle, ['complete', 'revoked'], true)) {
                $this->youtube->transitionComplete($run->broadcast_id);
            }
            $run->update(['youtube_lifecycle' => 'complete']);
        }
        $run->update(['status' => 'finalized', 'error' => null]);
    }

    public function reconcile(LiveRun $run): void
    {
        $this->selectConnection($run);
        if (! $run->broadcast_id || ! $run->stream_id) return;
        $stream = $this->youtube->liveStream($run->stream_id);
        $broadcast = $this->youtube->liveBroadcast($run->broadcast_id);
        if (! $stream || ! $broadcast) return;

        $streamStatus = $stream['status']['streamStatus'] ?? 'unknown';
        $healthStatus = $stream['status']['healthStatus']['status'] ?? 'unknown';
        $lifecycle = $broadcast['status']['lifeCycleStatus'] ?? 'unknown';
        $canTransition = $streamStatus === 'active'
            && in_array($healthStatus, ['good', 'ok'], true)
            && ($broadcast['contentDetails']['boundStreamId'] ?? null) === $run->stream_id
            && ($broadcast['status']['privacyStatus'] ?? null) === 'private'
            && ($broadcast['contentDetails']['enableAutoStart'] ?? false) === true
            && in_array($lifecycle, ['ready', 'testing'], true);
        if ($canTransition) {
            $transitioned = $this->youtube->transitionLive($run->broadcast_id);
            $lifecycle = $transitioned['status']['lifeCycleStatus'] ?? $lifecycle;
        }
        $run->update(['stream_status' => $streamStatus, 'health_status' => $healthStatus, 'youtube_lifecycle' => $lifecycle, 'status' => $lifecycle === 'live' ? 'streaming' : $run->status]);
    }

    private function selectConnection(LiveRun $run): void
    {
        $connection = $run->created_by ? YouTubeConnection::where('user_id', $run->created_by)->first() : null;
        if ($connection) $this->youtube->setConnection($connection);
    }
}
