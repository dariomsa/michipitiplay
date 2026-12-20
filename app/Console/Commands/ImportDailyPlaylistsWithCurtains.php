<?php

namespace App\Console\Commands;

use App\Models\ActivityLog;
use App\Models\Cortinilla;
use App\Models\LiveRun;
use App\Models\LiveRunItem;
use App\Models\ScheduleSlot;
use App\Models\User;
use App\Models\Video;
use Carbon\Carbon;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Throwable;

class ImportDailyPlaylistsWithCurtains extends Command
{
    protected $signature = 'play:import-daily-playlists-with-curtains
                            {path=storage/app/private/parrillas_diarias : Carpeta con los CSV diarios}
                            {--usage= : CSV uso_por_pase.csv alternativo}
                            {--dry-run : Valida sin crear registros}';

    protected $description = 'Crea parrillas diarias con la secuencia exacta de videos y cortinillas';

    public function handle(): int
    {
        $directory = is_dir($this->argument('path')) ? $this->argument('path') : base_path($this->argument('path'));
        $usagePath = $this->option('usage') ?: $directory . '/uso_por_pase.csv';
        $usagePath = is_file($usagePath) ? $usagePath : base_path($usagePath);
        $files = glob(rtrim($directory, '/') . '/????-??-??.csv') ?: [];
        sort($files);

        if (! $files) return $this->abortImport('No se encontraron CSV diarios.');
        if (! is_file($usagePath)) return $this->abortImport("No se encontró uso_por_pase.csv: {$usagePath}");

        $usage = $this->readUsage($usagePath);
        $adminId = User::where('email', 'admin@admin')->value('id') ?: User::query()->value('id');
        if (! $adminId) return $this->abortImport('No existe un usuario para asignar como creador.');

        $created = $skipped = $failed = 0;
        foreach ($files as $file) {
            try {
                $daily = $this->readDaily($file);
                $result = $this->importFile($daily, $usage[$daily['date']] ?? [], $adminId);
                if ($result === 'skipped') {
                    $skipped++;
                    $this->line('Omitida (ya existe): ' . basename($file) . ' · ' . $daily['block']);
                    continue;
                }
                $created++;
                $this->info(($this->option('dry-run') ? 'Validada: ' : 'Creada: ') . basename($file) . ' · ' . $daily['block'] . ' · ' . $result['items'] . ' elementos');
            } catch (Throwable $exception) {
                $failed++;
                $this->error(basename($file) . ': ' . $exception->getMessage());
            }
        }

        $this->newLine();
        $this->info("Resultado: {$created} parrillas " . ($this->option('dry-run') ? 'validadas' : 'creadas') . ", {$skipped} omitidas, {$failed} errores.");
        return $failed ? self::FAILURE : self::SUCCESS;
    }

    private function readDaily(string $file): array
    {
        $rows = $this->readCsv($file);
        foreach (['fecha', 'orden', 'inicio_iso', 'duracion_s', 'video_id', 'bloque'] as $column) {
            if (! array_key_exists($column, $rows[0] ?? [])) throw new \RuntimeException("Falta la columna {$column}.");
        }
        usort($rows, fn (array $a, array $b): int => ((int) $a['orden']) <=> ((int) $b['orden']));
        $date = trim((string) $rows[0]['fecha']);
        $block = trim((string) $rows[0]['bloque']);
        if (! $block) throw new \RuntimeException('El bloque está vacío.');
        foreach ($rows as $row) {
            if ($row['fecha'] !== $date || $row['bloque'] !== $block) throw new \RuntimeException('El CSV tiene fechas o bloques mezclados.');
        }
        return ['rows' => $rows, 'date' => $date, 'block' => $block];
    }

    private function readUsage(string $file): array
    {
        $byDate = [];
        foreach ($this->readCsv($file) as $row) {
            $byDate[$row['fecha']][] = $row;
        }
        foreach ($byDate as &$rows) usort($rows, fn (array $a, array $b): int => ((int) $a['orden']) <=> ((int) $b['orden']));
        return $byDate;
    }

    private function readCsv(string $file): array
    {
        $handle = fopen($file, 'rb');
        if (! $handle) throw new \RuntimeException('No se pudo abrir el CSV.');
        $header = fgetcsv($handle) ?: [];
        $header[0] = preg_replace('/^\xEF\xBB\xBF/', '', (string) $header[0]);
        $rows = [];
        while (($values = fgetcsv($handle)) !== false) {
            if (count($values) !== count($header)) continue;
            $row = array_combine($header, $values);
            if ($row) $rows[] = $row;
        }
        fclose($handle);
        if (! $rows) throw new \RuntimeException('El CSV está vacío.');
        return $rows;
    }

    private function importFile(array $daily, array $usage, int $adminId): string|array
    {
        $first = Carbon::parse($daily['rows'][0]['inicio_iso'])->setTimezone(config('app.timezone', 'America/Guayaquil'));
        if (LiveRun::where('title', $daily['block'])->whereDate('scheduled_start_at', $first->toDateString())->exists()) return 'skipped';

        $videos = Video::whereIn('youtube_id', array_column($daily['rows'], 'video_id'))->get()->keyBy('youtube_id');
        $missingVideos = collect($daily['rows'])->pluck('video_id')->reject(fn ($id) => $videos->has($id));
        if ($missingVideos->isNotEmpty()) throw new \RuntimeException('Videos no encontrados: ' . $missingVideos->unique()->implode(', '));

        $curtains = Cortinilla::where('active', true)->where('approved_live', true)->get()->keyBy(fn (Cortinilla $c) => Str::lower($c->name));
        $usageByOrder = collect($usage)->keyBy(fn (array $row) => (int) $row['orden']);
        $videoIndex = 0;
        $maxPosition = count($daily['rows']) + count($usage);
        $sequence = [];
        for ($position = 1; $position <= $maxPosition; $position++) {
            if ($usageByOrder->has($position)) {
                $row = $usageByOrder->get($position);
                $filename = trim((string) ($row['archivo'] ?? ''));
                if ($filename === '') continue;
                $name = Str::lower(pathinfo($filename, PATHINFO_FILENAME));
                $curtain = $curtains->get($name);
                if (! $curtain) throw new \RuntimeException("Cortinilla no encontrada en la base: {$filename}");
                $seconds = (int) $row['duracion_hueco_s'];
                if ($seconds < 1 || $seconds > $curtain->duration_seconds) throw new \RuntimeException("Duración inválida para {$filename}: {$seconds}s");
                $sequence[] = ['type' => 'cortinilla', 'cortinilla' => $curtain, 'seconds' => $seconds, 'cue' => $row['cue'] ?? null];
                continue;
            }
            if (! isset($daily['rows'][$videoIndex])) continue;
            $row = $daily['rows'][$videoIndex++];
            $sequence[] = ['type' => 'video', 'video' => $videos[$row['video_id']], 'seconds' => (int) $row['duracion_s'], 'cue' => null];
        }
        if ($videoIndex !== count($daily['rows'])) throw new \RuntimeException('No se pudieron ubicar todos los videos en la secuencia.');
        if ($this->option('dry-run')) return ['items' => count($sequence)];

        return DB::transaction(function () use ($daily, $sequence, $adminId, $first): array {
            $totalSeconds = array_sum(array_column($sequence, 'seconds'));
            $run = LiveRun::create([
                'status' => 'prepared',
                'title' => $daily['block'],
                'description' => $daily['block'],
                'scheduled_start_at' => $first,
                'duration_minutes' => max(1, (int) ceil($totalSeconds / 60)),
                'duration_seconds' => $totalSeconds,
                'items_count' => count($sequence),
                'created_by' => $adminId,
                'prepared_at' => now(),
            ]);
            $cursor = $first->copy();
            $videoOrder = 0;
            foreach ($sequence as $position => $item) {
                LiveRunItem::create([
                    'live_run_id' => $run->id,
                    'video_id' => $item['type'] === 'video' ? $item['video']->id : null,
                    'cortinilla_id' => $item['type'] === 'cortinilla' ? $item['cortinilla']->id : null,
                    'item_type' => $item['type'],
                    'position' => $position + 1,
                    'seconds' => $item['seconds'],
                    'cue' => $item['cue'],
                ]);
                if ($item['type'] === 'video') {
                    ScheduleSlot::create([
                        'slot_key' => (string) Str::uuid(),
                        'live_run_id' => $run->id,
                        'video_id' => $item['video']->id,
                        'mode' => 'live',
                        'starts_at' => $cursor,
                        'seconds' => $item['seconds'],
                        'estimated' => false,
                        'created_by' => $adminId,
                    ]);
                    $videoOrder++;
                }
                $cursor->addSeconds($item['seconds']);
            }
            ActivityLog::create([
                'user_id' => $adminId,
                'action' => 'Parrilla diaria con cortinillas importada',
                'detail' => $daily['block'] . ' · ' . $daily['date'] . ' · ' . count($sequence) . ' elementos',
                'subject_type' => LiveRun::class,
                'subject_id' => $run->id,
            ]);
            return ['items' => count($sequence)];
        });
    }

    private function abortImport(string $message): int
    {
        $this->error($message);
        return self::FAILURE;
    }
}
