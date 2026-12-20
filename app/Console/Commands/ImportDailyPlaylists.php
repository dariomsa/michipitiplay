<?php

namespace App\Console\Commands;

use App\Models\ActivityLog;
use App\Models\LiveRun;
use App\Models\ScheduleSlot;
use App\Models\User;
use App\Models\Video;
use Carbon\Carbon;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Throwable;

class ImportDailyPlaylists extends Command
{
    protected $signature = 'play:import-daily-playlists
                            {path=storage/app/private/parrillas_diarias : Carpeta con los CSV diarios}
                            {--dry-run : Valida los archivos sin crear registros}';

    protected $description = 'Crea una parrilla Live por cada CSV diario';

    public function handle(): int
    {
        $path = (string) $this->argument('path');
        $directory = is_dir($path) ? $path : base_path($path);
        $files = glob(rtrim($directory, '/') . '/*.csv') ?: [];
        sort($files);

        if (! $files) {
            $this->error("No se encontraron CSV en {$directory}.");
            return self::FAILURE;
        }

        $adminId = User::where('email', 'admin@admin')->value('id') ?: User::query()->value('id');
        if (! $adminId) {
            $this->error('No existe un usuario para asignar como creador de las parrillas.');
            return self::FAILURE;
        }

        $created = $skipped = $failed = $rowsTotal = 0;
        foreach ($files as $file) {
            try {
                $data = $this->readFile($file);
                $rowsTotal += count($data['rows']);
                $result = $this->importFile($data, $adminId);

                if ($result === 'skipped') {
                    $skipped++;
                    $this->line('Omitida (ya existe): ' . basename($file) . ' · ' . $data['block']);
                    continue;
                }

                $created++;
                $this->info(($this->option('dry-run') ? 'Validada: ' : 'Creada: ') . basename($file) . ' · ' . $data['block'] . ' · ' . count($data['rows']) . ' videos');
                if ($result['missing_media'] > 0) {
                    $this->warn("  {$result['missing_media']} videos todavía no tienen archivo local sincronizado.");
                }
            } catch (Throwable $exception) {
                $failed++;
                $this->error(basename($file) . ': ' . $exception->getMessage());
            }
        }

        $this->newLine();
        $this->info("Resultado: {$created} parrillas " . ($this->option('dry-run') ? 'validadas' : 'creadas') . ", {$skipped} omitidas, {$failed} errores, {$rowsTotal} espacios revisados.");
        return $failed > 0 ? self::FAILURE : self::SUCCESS;
    }

    private function readFile(string $file): array
    {
        $handle = fopen($file, 'rb');
        if (! $handle) throw new \RuntimeException('No se pudo abrir el archivo.');

        $header = fgetcsv($handle);
        if (! $header) {
            fclose($handle);
            throw new \RuntimeException('El CSV está vacío.');
        }
        $header[0] = preg_replace('/^\xEF\xBB\xBF/', '', (string) $header[0]);
        $rows = [];
        while (($values = fgetcsv($handle)) !== false) {
            if (count($values) !== count($header)) continue;
            $row = array_combine($header, $values);
            if ($row && trim((string) ($row['video_id'] ?? '')) !== '') $rows[] = $row;
        }
        fclose($handle);

        $required = ['fecha', 'orden', 'tipo', 'modalidad', 'inicio_iso', 'fin_iso', 'duracion_s', 'video_id', 'bloque'];
        foreach ($required as $column) {
            if (! in_array($column, $header, true)) throw new \RuntimeException("Falta la columna {$column}.");
        }
        if (! $rows) throw new \RuntimeException('El CSV no tiene espacios de programación.');

        usort($rows, fn (array $a, array $b): int => ((int) $a['orden']) <=> ((int) $b['orden']));
        $block = trim((string) $rows[0]['bloque']);
        $date = trim((string) $rows[0]['fecha']);
        if ($block === '') throw new \RuntimeException('El campo bloque está vacío.');
        foreach ($rows as $row) {
            if (trim((string) $row['bloque']) !== $block) throw new \RuntimeException('El archivo contiene más de un bloque.');
            if (trim((string) $row['fecha']) !== $date) throw new \RuntimeException('El archivo contiene más de una fecha.');
            if (strtoupper(trim((string) $row['tipo'])) !== 'VIDEO') throw new \RuntimeException('Solo se admiten filas tipo VIDEO.');
            if (! is_numeric($row['duracion_s']) || (int) $row['duracion_s'] < 1) throw new \RuntimeException('Existe una duración inválida.');
        }

        return ['rows' => $rows, 'block' => $block, 'date' => $date];
    }

    private function importFile(array $data, int $adminId): string|array
    {
        $first = Carbon::parse($data['rows'][0]['inicio_iso'])->setTimezone(config('app.timezone', 'America/Guayaquil'));
        $last = Carbon::parse($data['rows'][count($data['rows']) - 1]['fin_iso'])->setTimezone(config('app.timezone', 'America/Guayaquil'));
        $existing = LiveRun::where('title', $data['block'])->whereDate('scheduled_start_at', $first->toDateString())->first();
        if ($existing) return 'skipped';

        $videos = Video::whereIn('youtube_id', array_column($data['rows'], 'video_id'))->get()->keyBy('youtube_id');
        $missing = collect($data['rows'])->pluck('video_id')->reject(fn ($id) => $videos->has($id))->values();
        if ($missing->isNotEmpty()) throw new \RuntimeException('Videos no encontrados en Biblioteca: ' . $missing->implode(', '));

        $durationMinutes = max(1, (int) ceil($first->diffInSeconds($last) / 60));
        $missingMedia = $videos->filter(fn (Video $video): bool => ! $video->media_path || $video->media_status !== 'available')->count();
        if ($this->option('dry-run')) return ['missing_media' => $missingMedia];

        return DB::transaction(function () use ($data, $adminId, $first, $durationMinutes, $videos, $missingMedia): array {
            $run = LiveRun::create([
                'status' => 'prepared',
                'title' => $data['block'],
                'description' => $data['block'],
                'scheduled_start_at' => $first,
                'duration_minutes' => $durationMinutes,
                'items_count' => count($data['rows']),
                'created_by' => $adminId,
                'prepared_at' => now(),
            ]);

            foreach ($data['rows'] as $row) {
                $start = Carbon::parse($row['inicio_iso'])->setTimezone(config('app.timezone', 'America/Guayaquil'));
                ScheduleSlot::create([
                    'slot_key' => (string) Str::uuid(),
                    'live_run_id' => $run->id,
                    'video_id' => $videos[$row['video_id']]->id,
                    'mode' => 'live',
                    'starts_at' => $start,
                    'seconds' => (int) $row['duracion_s'],
                    'estimated' => false,
                    'created_by' => $adminId,
                ]);
            }

            ActivityLog::create([
                'user_id' => $adminId,
                'action' => 'Parrilla diaria importada',
                'detail' => $data['block'] . ' · ' . $data['date'] . ' · ' . count($data['rows']) . ' videos',
                'subject_type' => LiveRun::class,
                'subject_id' => $run->id,
            ]);

            return ['missing_media' => $missingMedia];
        });
    }
}
