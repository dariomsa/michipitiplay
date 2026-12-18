<?php

namespace Database\Seeders;

use App\Models\Permission;
use App\Models\Role;
use App\Models\User;
use App\Models\EditorialFamily;
use App\Models\Video;
use App\Models\VideoImport;
use App\Models\VideoReview;
use Illuminate\Support\Facades\Hash;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        foreach ([
            'Arte / entretenimiento',
            'Conocimiento / bienestar',
            'Deportes / perfiles',
            'Diálogos sin Sombrero / cultura',
            'En el Sillón / entrevistas personales',
            'Gastando Suela / ciudad',
            'Gastronomía',
            'Sociedad / territorio',
        ] as $sortOrder => $name) {
            EditorialFamily::updateOrCreate(['name' => $name], ['sort_order' => $sortOrder, 'active' => true]);
        }

        $permissions = [
            'play.access' => 'Acceso a Michipiti Play',
            'play.manage' => 'Gestionar catálogo audiovisual',
            'play.review' => 'Revisar fichas Web y Live',
            'play.schedule' => 'Gestionar parrilla DEMO',
            'play.control' => 'Consultar control y auditoría',
        ];
        $permissionModels = collect($permissions)->mapWithKeys(fn ($label, $name) => [$name => Permission::firstOrCreate(['name' => $name], ['label' => $label])]);
        $role = Role::firstOrCreate(['name' => 'administrator'], ['label' => 'Administrador']);
        $role->permissions()->sync($permissionModels->pluck('id'));
        $admin = User::updateOrCreate(['email' => 'admin@admin'], ['name' => 'Administrador', 'password' => Hash::make('admin')]);
        $admin->roles()->syncWithoutDetaching([$role->id]);

        $path = base_path('public/referencia/Michipiti_Play_V01.html');
        if (! is_file($path) || Video::query()->exists()) return;
        $html = file_get_contents($path);
        $marker = 'globalThis.PlaySeed = ';
        $start = strpos($html, $marker);
        $end = $start === false ? false : strpos($html, '";', $start);
        if ($start === false || $end === false) return;
        $literal = substr($html, $start + strlen($marker), $end - ($start + strlen($marker)) + 1);
        $csv = json_decode($literal, true, 512, JSON_THROW_ON_ERROR);
        $lines = preg_split('/\r\n|\r|\n/', $csv, -1, PREG_SPLIT_NO_EMPTY);
        $headers = array_map(fn ($value) => Str::lower(Str::ascii(trim($value))), str_getcsv(array_shift($lines)));
        $import = VideoImport::create(['user_id' => $admin->id, 'kind' => 'csv', 'original_filename' => 'EC_PLAY_preseleccion_93_videos.csv', 'path' => null, 'mapping' => $headers]);
        $header = array_flip($headers);
        foreach ($lines as $line) {
            $row = str_getcsv($line);
            if (count($row) < count($headers)) continue;
            $url = $row[$header['enlace'] ?? -1] ?? '';
            if (! preg_match('~(?:v=|youtu\.be/|/(?:shorts|embed|live)/)([A-Za-z0-9_-]{11})~', $url, $id)) continue;
            $get = fn (string $key) => $row[$header[$key] ?? -1] ?? null;
            $video = Video::create([
                'youtube_id' => $id[1], 'original_group' => $get('grupo'), 'original_title' => $get('titulo del video'),
                'original_url' => $url, 'original_date' => $get('tiempo de publicacion del video'),
                'duration_minutes' => is_numeric(str_replace(',', '.', (string) $get('duracion minutos'))) ? str_replace(',', '.', $get('duracion minutos')) : null,
                'views' => is_numeric($get('vistas')) ? (int) $get('vistas') : null, 'watch_hours' => is_numeric($get('horas de reproduccion')) ? $get('horas de reproduccion') : null,
                'original_status' => $get('estado'), 'family' => $get('grupo'), 'video_import_id' => $import->id,
            ]);
            foreach (['web', 'live'] as $mode) VideoReview::create(['video_id' => $video->id, 'mode' => $mode]);
        }
        $import->update(['rows_count' => $import->videos()->count()]);
    }
}
