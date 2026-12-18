<?php

namespace App\Console\Commands;

use App\Models\LiveRun;
use App\Models\ScheduleSlot;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;

class ClearPlaySchedules extends Command
{
    protected $signature = 'play:clear-schedules {--force : Permite limpiar aunque exista una ejecución activa}';
    protected $description = 'Elimina solo parrillas y ejecuciones Live, conservando videos y archivos';

    public function handle(): int
    {
        $active = LiveRun::whereIn('status', ['checking', 'streaming', 'paused'])->get();
        if ($active->isNotEmpty() && ! $this->option('force')) {
            $this->error('No se limpiaron las parrillas porque existe una emisión activa o pausada: ' . $active->pluck('id')->implode(', ') . '. Finalízala primero o usa --force.');
            return self::FAILURE;
        }

        $slots = ScheduleSlot::count();
        $runs = LiveRun::count();
        DB::transaction(function (): void {
            ScheduleSlot::query()->delete();
            LiveRun::query()->delete();
        });

        $this->info("Programación limpiada: {$slots} espacios y {$runs} ejecuciones Live eliminados.");
        $this->comment('Videos, archivos sincronizados, familias y revisiones fueron conservados.');
        return self::SUCCESS;
    }
}
