<?php

namespace App\Console\Commands;

use App\Models\ActivityLog;
use App\Models\Video;
use App\Models\VideoImport;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;

class ClearPlayVideos extends Command
{
    protected $signature = 'play:clear-videos {--force : Ejecutar sin pedir confirmación}';
    protected $description = 'Elimina todos los videos, revisiones, horarios y archivos de importación de Michipiti Play';

    public function handle(): int
    {
        $videos = Video::count();
        $imports = VideoImport::get();

        if (! $this->option('force') && ! $this->confirm("Se eliminarán {$videos} videos y sus datos relacionados. ¿Continuar?")) {
            $this->info('Operación cancelada.');
            return self::SUCCESS;
        }

        DB::transaction(function () use ($imports, $videos): void {
            foreach ($imports as $import) {
                if ($import->path) Storage::disk('local')->delete($import->path);
            }
            Video::query()->delete();
            VideoImport::query()->delete();
            ActivityLog::create([
                'user_id' => auth()->id(),
                'action' => 'Catálogo limpiado',
                'detail' => "{$videos} videos eliminados para preparar un canal de prueba.",
            ]);
        });

        $this->info("Catálogo limpiado: {$videos} videos eliminados.");
        $this->line('Usuarios, roles, permisos y piezas de autopauta no fueron modificados.');
        return self::SUCCESS;
    }
}
