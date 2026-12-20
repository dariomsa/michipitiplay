<?php

namespace App\Services;

use App\Models\LiveRun;
use App\Models\ScheduleSlot;
use App\Models\Cortinilla;
use App\Models\LiveRunItem;
use Illuminate\Support\Facades\Storage;
use Symfony\Component\Process\Process;
use RuntimeException;

class FfmpegService
{
    public function startPersistent(LiveRun $run): int
    {
        $unit = sprintf('%s@%d.service', config('services.michipiti_live.systemd_unit', 'michipiti-play-live'), $run->id);
        $result = new Process(['sudo', '-n', 'systemctl', 'start', $unit]);
        $result->setTimeout(30);
        $result->run();
        if ($result->getExitCode() !== 0) throw new RuntimeException('No se pudo iniciar el servicio persistente de FFmpeg. Verifica systemd y los permisos de www-data.');
        $info = $this->serviceInfo($run);
        if (! $info['running']) throw new RuntimeException('El servicio systemd no quedó activo. Revisa el log de FFmpeg.');
        return $info['pid'];
    }

    public function stopPersistent(LiveRun $run): void
    {
        $unit = sprintf('%s@%d.service', config('services.michipiti_live.systemd_unit', 'michipiti-play-live'), $run->id);
        $process = new Process(['sudo', '-n', 'systemctl', 'stop', $unit]);
        $process->setTimeout(30);
        $process->run();
        if ($process->getExitCode() !== 0) throw new RuntimeException('No se pudo detener el servicio persistente de FFmpeg.');
    }

    public function serviceInfo(LiveRun $run): array
    {
        $unit = sprintf('%s@%d.service', config('services.michipiti_live.systemd_unit', 'michipiti-play-live'), $run->id);
        $result = new Process(['systemctl', 'show', $unit, '--property=MainPID,ActiveState,SubState,ExecMainStatus', '--no-pager']);
        $result->setTimeout(30);
        $result->run();
        $values = [];
        foreach (preg_split('/\R/', trim($result->getOutput())) as $line) {
            if (str_contains($line, '=')) [$key, $value] = explode('=', $line, 2); else continue;
            $values[$key] = $value;
        }
        return ['running' => ($values['ActiveState'] ?? null) === 'active' && ($values['SubState'] ?? null) === 'running', 'pid' => (int) ($values['MainPID'] ?? 0), 'exit_code' => $values['ExecMainStatus'] ?? null];
    }

    public function runForeground(LiveRun $run, iterable $slots, iterable $cortinillas = [], iterable $items = []): int
    {
        [$command, $logPath] = $this->commandFor($run, $slots, $cortinillas, $items);
        $run->update(['ffmpeg_log_path' => $logPath, 'status' => 'checking', 'error' => null]);
        $process = new Process($command);
        $process->setTimeout(null);
        $exitCode = $process->run(function (string $type, string $buffer) use ($logPath): void {
            $safe = preg_replace('~rtmp://\S+~', 'rtmp://[redacted]', $buffer);
            file_put_contents(Storage::disk('local')->path($logPath), $safe, FILE_APPEND | LOCK_EX);
        });
        return (int) $exitCode;
    }

    public function inspect(?int $pid, ?string $logPath): array
    {
        $running = $pid && is_dir('/proc/' . $pid);
        $log = $logPath && Storage::disk('local')->exists($logPath) ? Storage::disk('local')->get($logPath) : null;
        if ($log !== null) {
            $log = preg_replace('~rtmp://\S+~', 'rtmp://[redacted]', $log);
            $log = implode("\n", array_slice(preg_split('/\R/', $log), -30));
        }
        return ['running' => $running, 'log' => $log];
    }

    public function start(LiveRun $run, iterable $slots): int
    {
        $items = $run->items()->with(['video', 'cortinilla'])->get();
        [$arguments, $logPath] = $this->commandFor($run, $slots, $run->cortinillas()->where('active', true)->where('approved_live', true)->get(), $items);
        $run->update(['ffmpeg_log_path' => $logPath]);
        $process = new Process($arguments);
        $process->disableOutput();
        $process->setTimeout(null);
        $process->start();
        if (! $process->isRunning()) throw new RuntimeException('FFmpeg no pudo iniciar.');
        return (int) $process->getPid();
    }

    private function commandFor(LiveRun $run, iterable $slots, iterable $cortinillas = [], iterable $items = []): array
    {
        $paths = [];
        $playlistLines = [];
        if (is_countable($items) && count($items) > 0) {
            foreach ($items as $item) {
                if (! $item instanceof LiveRunItem) continue;
                $path = $item->item_type === 'video' ? $item->video?->media_path : $item->cortinilla?->path;
                if (! $path || ! Storage::disk('local')->exists($path)) throw new RuntimeException('Falta un archivo local de la parrilla.');
                $playlistLines[] = "file '" . str_replace("'", "'\\''", Storage::disk('local')->path($path)) . "'";
                $playlistLines[] = 'duration ' . $item->seconds;
            }
        }
        $curtainPaths = [];
        foreach ($cortinillas as $cortinilla) {
            if (! $cortinilla instanceof Cortinilla || ! Storage::disk('local')->exists($cortinilla->path)) throw new RuntimeException('Falta un archivo local de cortinilla.');
            $curtainPaths[] = Storage::disk('local')->path($cortinilla->path);
        }
        $curtainIndex = 0;
        foreach ($slots as $slot) {
            $path = $slot->video->media_path;
            if (! $path || ! Storage::disk('local')->exists($path)) throw new RuntimeException('Falta un archivo local de la parrilla.');
            $paths[] = Storage::disk('local')->path($path);
            if ($curtainPaths) $paths[] = $curtainPaths[$curtainIndex++ % count($curtainPaths)];
        }
        if (! $paths && ! $playlistLines) throw new RuntimeException('No hay archivos para emitir.');

        $playlist = 'live-runs/' . $run->id . '.txt';
        if (! $playlistLines) $playlistLines = collect($paths)->map(fn (string $path): string => "file '" . str_replace("'", "'\\''", $path) . "'")->all();
        $contents = implode("\n", $playlistLines) . "\n";
        Storage::disk('local')->put($playlist, $contents);
        $rtmp = rtrim((string) $run->ingestion_address, '/') . '/' . $run->stream_name;
        if (! $run->ingestion_address || ! $run->stream_name) throw new RuntimeException('YouTube no devolvió los datos RTMP.');

        $logPath = 'live-runs/' . $run->id . '.log';
        Storage::disk('local')->put($logPath, 'FFmpeg iniciado: ' . now()->toIso8601String() . "\n");
        $arguments = [
            'ffmpeg', '-hide_banner', '-loglevel', 'warning', '-re', '-stream_loop', '-1', '-f', 'concat', '-safe', '0', '-i', Storage::disk('local')->path($playlist),
            '-c:v', 'libx264', '-preset', 'veryfast', '-b:v', '2500k', '-maxrate', '2500k', '-bufsize', '5000k', '-pix_fmt', 'yuv420p', '-g', '60',
            '-c:a', 'aac', '-b:a', '128k', '-ar', '44100', ...($run->duration_seconds || $run->duration_minutes ? ['-t', (string) ($run->duration_seconds ?: ((int) $run->duration_minutes * 60))] : []), '-f', 'flv', $rtmp,
        ];
        return [$arguments, $logPath];
    }
}
