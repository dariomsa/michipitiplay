<?php

namespace App\Console\Commands;

use App\Models\ActivityLog;
use App\Models\Video;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;

class ApproveCatalogLive extends Command
{
    protected $signature = 'play:approve-catalog-live {--reviewer=Administrador : Nombre del responsable de la aprobación}';
    protected $description = 'Aprueba todos los videos del catálogo para emisión Live';

    public function handle(): int
    {
        $count = 0;
        $reviewer = (string) $this->option('reviewer');

        DB::transaction(function () use (&$count, $reviewer): void {
            Video::query()->with('reviews')->chunkById(100, function ($videos) use (&$count, $reviewer): void {
                foreach ($videos as $video) {
                    $video->reviews()->updateOrCreate(
                        ['mode' => 'live'],
                        [
                            'decision' => 'demo',
                            'reviewer' => $reviewer,
                            'reason' => 'Aprobación masiva del catálogo para producción Live.',
                            'reviewed_at' => now(),
                        ]
                    );
                    $count++;
                }
            });

            ActivityLog::create([
                'action' => 'Catálogo aprobado para Live',
                'detail' => "{$count} videos aprobados para producción.",
            ]);
        });

        $this->info("Catálogo aprobado para Live: {$count} videos.");
        return self::SUCCESS;
    }
}
