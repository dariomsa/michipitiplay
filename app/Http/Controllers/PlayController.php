<?php

namespace App\Http\Controllers;

use App\Models\ActivityLog;
use App\Models\Cortinilla;
use App\Models\EditorialFamily;
use App\Models\LiveRun;
use App\Models\Promo;
use App\Models\ScheduleSlot;
use App\Models\Video;
use App\Models\VideoImport;
use App\Models\VideoReview;
use App\Models\YouTubeConnection;
use App\Services\YouTubeService;
use App\Services\FfmpegService;
use App\Services\LiveRunService;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;
use Illuminate\View\View;
use Throwable;
use Carbon\Carbon;

class PlayController extends Controller
{
    public function home(): View { return view('play.inicio', ['stats' => $this->stats()]); }

    public function library(Request $request): View
    {
        $videos = Video::with('reviews')->when($request->filled('q'), function ($q) use ($request) {
            $term = '%' . $request->string('q') . '%';
            $q->where(fn ($inner) => $inner->where('original_title', 'like', $term)->orWhere('original_url', 'like', $term)->orWhere('youtube_id', 'like', $term));
        })->when($request->filled('family'), fn ($q) => $q->where('family', $request->string('family')))
            ->when($request->filled('editorial'), fn ($q) => $q->where('editorial_status', $request->string('editorial')))
            ->orderBy($request->input('sort') === 'title' ? 'original_title' : 'id')->paginate(16)->withQueryString();
        $selectedVideo = $request->filled('video') ? Video::with('reviews')->find($request->integer('video')) : null;
        return view('play.biblioteca', ['videos' => $videos, 'families' => EditorialFamily::where('active', true)->orderBy('sort_order')->pluck('name'), 'stats' => $this->stats(), 'selectedVideo' => $selectedVideo]);
    }

    public function ingest(): View { return view('play.ingesta'); }

    public function ingestLinks(Request $request, YouTubeService $youtube): RedirectResponse
    {
        $data = $request->validate(['links' => ['required', 'string', 'max:100000']]);
        $added = 0; $duplicates = 0; $metadataLoaded = 0; $metadataPending = 0;
        $import = VideoImport::create(['user_id' => $request->user()->id, 'kind' => 'link']);
        foreach (preg_split('/[\s,;]+/', trim($data['links'])) as $url) {
            if (! preg_match('~(?:v=|youtu\.be/|/(?:shorts|embed|live)/)([A-Za-z0-9_-]{11})~', $url, $match)) continue;
            if (Video::where('youtube_id', $match[1])->exists()) { $duplicates++; continue; }
            $metadata = null;
            try {
                $metadata = $youtube->videoMetadata($match[1]);
            } catch (\Throwable) {
                $metadata = null;
            }
            if ($metadata) $metadataLoaded++; else $metadataPending++;
            $video = Video::create(array_merge(['youtube_id' => $match[1], 'original_url' => $url, 'video_import_id' => $import->id], $metadata ?: []));
            foreach (['web', 'live'] as $mode) VideoReview::create(['video_id' => $video->id, 'mode' => $mode]);
            $added++;
        }
        $this->log('Ingesta por enlaces', "$added incorporados · $duplicates duplicados · $metadataLoaded con metadatos", $import);
        $message = "Ingesta completada: $added incorporados · $duplicates duplicados · $metadataLoaded con metadatos de YouTube";
        if ($metadataPending) $message .= " · $metadataPending pendientes de metadatos";
        return back()->with('success', $message . '.');
    }

    public function ingestCsv(Request $request): RedirectResponse
    {
        $request->validate(['catalog' => ['required', 'file', 'mimes:csv,txt', 'max:5120']]);
        $file = $request->file('catalog');
        $path = $file->store('catalog-imports');
        $import = VideoImport::create(['user_id' => $request->user()->id, 'kind' => 'csv', 'original_filename' => $file->getClientOriginalName(), 'path' => $path]);
        $lines = preg_split('/\r\n|\r|\n/', $file->get());
        $headers = array_map(fn ($value) => Str::lower(Str::ascii(trim($value))), str_getcsv((string) array_shift($lines)));
        $map = array_flip($headers); $added = 0; $duplicates = 0;
        foreach ($lines as $line) {
            if (! trim($line)) continue;
            $row = str_getcsv($line); $url = $row[$map['enlace'] ?? -1] ?? '';
            if (! preg_match('~(?:v=|youtu\.be/|/(?:shorts|embed|live)/)([A-Za-z0-9_-]{11})~', $url, $match)) continue;
            if (Video::where('youtube_id', $match[1])->exists()) { $duplicates++; continue; }
            $get = fn ($key) => $row[$map[$key] ?? -1] ?? null;
            $video = Video::create(['youtube_id' => $match[1], 'original_group' => $get('grupo'), 'family' => $get('grupo'), 'original_title' => $get('titulo del video'), 'original_url' => $url, 'original_date' => $get('tiempo de publicacion del video'), 'duration_minutes' => is_numeric($get('duracion minutos')) ? str_replace(',', '.', $get('duracion minutos')) : null, 'views' => is_numeric($get('vistas')) ? (int) $get('vistas') : null, 'watch_hours' => is_numeric($get('horas de reproduccion')) ? $get('horas de reproduccion') : null, 'original_status' => $get('estado'), 'video_import_id' => $import->id]);
            foreach (['web', 'live'] as $mode) VideoReview::create(['video_id' => $video->id, 'mode' => $mode]);
            $added++;
        }
        $import->update(['rows_count' => $added, 'mapping' => $map]);
        $this->log('Ingesta CSV', "$added incorporados · $duplicates duplicados", $import);
        return back()->with('success', "CSV importado: $added incorporados · $duplicates duplicados.");
    }

    public function review(Request $request): View
    {
        $videos = Video::with('reviews')->when($request->filled('editorial'), fn ($q) => $q->where('editorial_status', $request->string('editorial')))->get();
        return view('play.revision', ['videos' => $videos, 'families' => EditorialFamily::where('active', true)->orderBy('sort_order')->pluck('name')]);
    }

    public function updateVideo(Request $request, Video $video): RedirectResponse
    {
        $data = $request->validate(['editorial_title' => ['nullable', 'string', 'max:255'], 'family' => ['nullable', 'string', 'max:120', 'exists:editorial_families,name'], 'synopsis' => ['nullable', 'string', 'max:4000'], 'tags' => ['nullable', 'string', 'max:4000'], 'status' => ['required', 'in:pending,reviewing,reviewed,rejected'], 'duration' => ['nullable', 'integer', 'min:1', 'max:86400'], 'freshness' => ['required', 'string', 'max:80'], 'quality' => ['required', 'string', 'max:80'], 'rights' => ['required', 'string', 'max:80'], 'commercial' => ['required', 'string', 'max:80'], 'restrictions' => ['nullable', 'string', 'max:4000'], 'asset' => ['nullable', 'string', 'max:4000'], 'notes' => ['nullable', 'string', 'max:4000']]);
        $video->update(['editorial_title' => $data['editorial_title'], 'family' => $data['family'], 'synopsis' => $data['synopsis'], 'tags' => $data['tags'], 'editorial_status' => $data['status'], 'confirmed_duration' => $data['duration'], 'freshness' => $data['freshness'], 'quality' => $data['quality'], 'rights' => $data['rights'], 'commercial' => $data['commercial'], 'restrictions' => $data['restrictions'], 'asset' => $data['asset'], 'notes' => $data['notes']]);
        $this->log('Ficha actualizada', '[' . $video->youtube_id . '] · ' . $video->title(), $video);
        return back()->with('success', 'Ficha guardada.');
    }

    public function updateReview(Request $request, Video $video): RedirectResponse
    {
        $data = $request->validate(['mode' => ['required', 'in:web,live'], 'decision' => ['required', 'in:pending,demo,rejected'], 'reviewer' => ['required', 'string', 'max:100'], 'reason' => ['required', 'string', 'max:4000']]);
        $review = $video->reviews()->updateOrCreate(['mode' => $data['mode']], ['decision' => $data['decision'], 'reviewer' => $data['reviewer'], 'reason' => $data['reason'], 'reviewed_at' => now()]);
        $this->log('Decisión ' . strtoupper($data['mode']), '[' . $video->youtube_id . '] · ' . $data['decision'], $review);
        return back()->with('success', 'Decisión guardada.');
    }

    public function syncMedia(Request $request, Video $video): RedirectResponse
    {
        $disk = Storage::disk('local');
        $files = $disk->files('videos');
        $title = Str::of($video->title())->ascii()->lower()->replaceMatches('/[^a-z0-9]+/', '')->toString();
        $youtubeId = Str::lower($video->youtube_id);
        $matches = collect($files)->filter(function (string $path) use ($disk, $title, $youtubeId): bool {
            $extension = Str::lower(pathinfo($path, PATHINFO_EXTENSION));
            if (! in_array($extension, ['mp4', 'mov', 'mkv', 'webm'], true)) return false;
            $name = Str::of(pathinfo($path, PATHINFO_FILENAME))->ascii()->lower()->replaceMatches('/[^a-z0-9]+/', '')->toString();
            return $name === $youtubeId || ($title !== '' && $name === $title);
        })->values();

        if ($matches->count() !== 1) {
            $video->update(['media_status' => 'error', 'media_error' => $matches->isEmpty() ? 'No se encontró un archivo cuyo nombre coincida con el ID o título.' : 'Hay más de un archivo posible; la asociación requiere revisión.', 'media_synced_at' => null]);
            return back()->withErrors(['media' => 'No se pudo identificar un único archivo para este video.']);
        }

        $path = $matches->first();
        $video->update(['media_status' => 'available', 'media_path' => $path, 'media_synced_at' => now(), 'media_error' => null]);
        $this->log('Fuente sincronizada', '[' . $video->youtube_id . '] · ' . basename($path), $video);
        return back()->with('success', 'Archivo sincronizado correctamente.');
    }

    public function schedule(): View
    {
        $runs = LiveRun::with(['slots.video', 'items.video', 'items.cortinilla'])
            ->whereHas('slots', fn ($query) => $query->where('mode', 'live'))
            ->orderByDesc('scheduled_start_at')
            ->get();

        return view('play.parrilla', [
            'runs' => $runs,
            'slots' => $runs->flatMap->slots,
            'videos' => Video::with('reviews')->whereHas('reviews', fn ($query) => $query->where('mode', 'live')->where('decision', 'demo'))->get(),
            'cortinillas' => Cortinilla::where('active', true)->where('approved_live', true)->orderBy('name')->get(),
            'families' => EditorialFamily::where('active', true)->orderBy('sort_order')->pluck('name'),
            'promos' => Promo::latest()->get(),
            'liveRun' => $runs->first(),
        ]);
    }

    public function addSlot(Request $request): RedirectResponse
    {
        $data = $request->validate([
            'video_ids' => ['required', 'array', 'min:1'],
            'video_ids.*' => ['integer', 'distinct', 'exists:videos,id'],
            'cortinilla_ids' => ['nullable', 'array'],
            'cortinilla_ids.*' => ['integer', 'distinct', 'exists:cortinillas,id'],
            'starts_at' => ['required', 'date'],
            'duration_minutes' => ['required', 'integer', 'min:1', 'max:10080'],
            'title' => ['required', 'string', 'max:255'],
            'description' => ['required', 'string', 'max:5000'],
        ]);

        $videos = Video::with('reviews')->whereIn('id', $data['video_ids'])->get()->keyBy('id');
        $cortinillaIds = array_values($data['cortinilla_ids'] ?? []);
        $cortinillas = Cortinilla::whereIn('id', $cortinillaIds)->where('active', true)->where('approved_live', true)->get()->keyBy('id');
        if (count($cortinillaIds) !== $cortinillas->count()) return back()->withErrors(['cortinilla_ids' => 'Todas las cortinillas deben estar activas y aprobadas para Live.'])->withInput();
        // datetime-local no incluye zona horaria; el formulario de la
        // parrilla siempre representa la hora local configurada para la app.
        $start = Carbon::parse($data['starts_at'], config('app.timezone', 'America/Guayaquil'));
        $durations = [];
        foreach ($data['video_ids'] as $videoId) {
            $video = $videos->get($videoId);
            if (! $video || $video->review('live')?->decision !== 'demo') return back()->withErrors(['video_ids' => 'Todos los videos deben estar aprobados para Live.'])->withInput();
            if ($video->media_status !== 'available') return back()->withErrors(['video_ids' => 'Todos los videos deben tener su archivo sincronizado.'])->withInput();
            if (! $video->durationSeconds()) return back()->withErrors(['video_ids' => 'Todos los videos deben tener una duración registrada.'])->withInput();
            $durations[$videoId] = $video->durationSeconds();
        }
        $cursor = $start->copy();
        $run = LiveRun::create(['status' => 'prepared', 'title' => $data['title'], 'description' => $data['description'], 'scheduled_start_at' => $start, 'duration_minutes' => $data['duration_minutes'], 'duration_seconds' => (int) $data['duration_minutes'] * 60, 'items_count' => count($data['video_ids']), 'created_by' => $request->user()->id, 'prepared_at' => now()]);

        foreach ($data['video_ids'] as $videoId) {
            $video = $videos->get($videoId);
            $seconds = $durations[$videoId];
            ScheduleSlot::create(['slot_key' => (string) Str::uuid(), 'live_run_id' => $run->id, 'video_id' => $video->id, 'mode' => 'live', 'starts_at' => $cursor, 'seconds' => $seconds, 'estimated' => false, 'created_by' => $request->user()->id]);
            $cursor->addSeconds($seconds);
        }

        foreach ($cortinillaIds as $position => $cortinillaId) {
            $run->cortinillas()->attach($cortinillaId, ['position' => $position]);
        }

        $this->log('Parrilla Live creada', $run->title . ' · ' . $run->items_count . ' videos', $run);
        return redirect()->route('parrilla')->with('success', 'Parrilla Live guardada. Puedes revisarla desde Control.');
    }

    public function prepareLive(Request $request): RedirectResponse
    {
        $slots = ScheduleSlot::with('video')->where('mode', 'live')->orderBy('starts_at')->get();
        if ($slots->isEmpty()) return back()->withErrors(['live' => 'Agrega al menos un video LIVE a la parrilla.']);
        $invalid = $slots->first(fn (ScheduleSlot $slot) => $slot->video->review('live')?->decision !== 'demo' || $slot->video->media_status !== 'available');
        if ($invalid) return back()->withErrors(['live' => 'Todos los videos LIVE deben estar aprobados y tener una fuente disponible.']);
        LiveRun::create(['status' => 'prepared', 'items_count' => $slots->count(), 'created_by' => $request->user()->id, 'prepared_at' => now()]);
        $this->log('Live preparado', $slots->count() . ' videos listos para prueba privada.');
        return redirect()->route('control')->with('success', 'Live preparado. Puedes revisar la configuración antes de iniciar la prueba privada.');
    }

    public function startPrivateTest(Request $request, LiveRunService $live): RedirectResponse
    {
        $run = $request->filled('run_id') ? LiveRun::find($request->integer('run_id')) : LiveRun::latest('prepared_at')->first();
        if (! $run) return back()->withErrors(['live' => 'Primero prepara un Live desde la Parrilla.']);
        if (! $run->broadcast_id && ! in_array($run->status, ['prepared', 'encoder_pending', 'paused'], true)) return back()->withErrors(['live' => 'La ejecución no tiene una emisión reutilizable. Prepara el Live antes de iniciar.']);
        try {
            $live->start($run->fresh());
            $this->log('Prueba privada iniciada', $run->items_count . ' videos enviados a YouTube Live.', $run);
            return back()->with('success', 'Prueba privada iniciada. YouTube está recibiendo la señal de FFmpeg.');
        } catch (Throwable $exception) {
            $run->update(['status' => 'error', 'error' => 'No fue posible iniciar la prueba privada.']);
            report($exception);
            return back()->withErrors(['live' => $exception instanceof \RuntimeException ? $exception->getMessage() : 'No fue posible iniciar la emisión privada. Revisa la conexión de YouTube y FFmpeg.']);
        }
    }

    public function pauseLive(Request $request, LiveRunService $live): RedirectResponse
    {
        $run = $request->filled('run_id') ? LiveRun::find($request->integer('run_id')) : LiveRun::latest('id')->first();
        if (! $run || ! in_array($run->status, ['checking', 'streaming'], true)) return back()->withErrors(['live' => 'Solo se puede pausar una emisión activa.']);
        try {
            $live->pause($run);
            $this->log('Live pausado', $run->title ?: 'Emisión Live', $run);
            return back()->with('success', 'La señal FFmpeg fue pausada.');
        } catch (Throwable $exception) {
            report($exception);
            return back()->withErrors(['live' => $exception->getMessage()]);
        }
    }

    public function finalizeLive(Request $request, LiveRunService $live): RedirectResponse
    {
        $run = $request->filled('run_id') ? LiveRun::find($request->integer('run_id')) : LiveRun::latest('id')->first();
        if (! $run || in_array($run->status, ['finalized', 'stopped'], true)) return back()->withErrors(['live' => 'No existe una emisión activa para finalizar.']);
        try {
            $live->finalize($run);
            $this->log('Live finalizado', $run->title ?: 'Emisión Live', $run);
            return back()->with('success', 'La emisión fue finalizada en YouTube.');
        } catch (Throwable $exception) {
            report($exception);
            return back()->withErrors(['live' => $exception->getMessage()]);
        }
    }

    public function diagnoseLive(Request $request, YouTubeService $youtube, FfmpegService $ffmpeg): RedirectResponse
    {
        $run = LiveRun::latest('id')->first();
        if (! $run?->broadcast_id || ! $run->stream_id) return back()->withErrors(['live' => 'No existe una emisión de YouTube asociada para diagnosticar.']);
        try {
            $process = $ffmpeg->inspect($run->ffmpeg_pid, $run->ffmpeg_log_path);
            $stream = $youtube->liveStream($run->stream_id);
            $broadcast = $youtube->liveBroadcast($run->broadcast_id);
            if (! $stream || ! $broadcast) throw new \RuntimeException('YouTube no devolvió la emisión o el stream existentes.');

            $streamStatus = $stream['status']['streamStatus'] ?? 'unknown';
            $healthStatus = $stream['status']['healthStatus']['status'] ?? 'unknown';
            $lifecycle = $broadcast['status']['lifeCycleStatus'] ?? 'unknown';
            $boundStream = $broadcast['contentDetails']['boundStreamId'] ?? null;
            $privacy = $broadcast['status']['privacyStatus'] ?? null;
            $autoStart = $broadcast['contentDetails']['enableAutoStart'] ?? false;
            $run->forceFill(['youtube_lifecycle' => $lifecycle, 'stream_status' => $streamStatus, 'health_status' => $healthStatus, 'status' => $lifecycle === 'live' ? 'streaming' : ($run->status === 'paused' ? 'paused' : ($process['running'] ? 'checking' : 'error')), 'error' => $run->status === 'paused' || $process['running'] ? null : 'FFmpeg no está ejecutándose.', 'youtube_error' => null])->save();

            $canTransition = $process['running'] && $streamStatus === 'active' && in_array($healthStatus, ['good', 'ok'], true) && $boundStream === $run->stream_id && $privacy === 'private' && $autoStart === true && in_array($lifecycle, ['ready', 'testing'], true);
            if ($canTransition) {
                $transitioned = $youtube->transitionLive($run->broadcast_id);
                $newLifecycle = $transitioned['status']['lifeCycleStatus'] ?? $lifecycle;
                $run->update(['youtube_lifecycle' => $newLifecycle, 'status' => $newLifecycle === 'live' ? 'streaming' : 'checking']);
                $lifecycle = $newLifecycle;
            }

            $message = 'Diagnóstico: FFmpeg ' . ($process['running'] ? 'activo' : 'detenido') . ' · stream ' . $streamStatus . ' · salud ' . $healthStatus . ' · emisión ' . $lifecycle . '.';
            if (! $canTransition && $lifecycle !== 'live') $message .= ' YouTube aún no cumple las condiciones para pasar a live.';
            if ($process['log']) $message .= ' Revisa el detalle técnico en Control.';
            $this->log('Live diagnosticado', $message, $run);
            return back()->with('success', $message);
        } catch (Throwable $exception) {
            $run->update(['status' => 'error', 'youtube_error' => $exception->getMessage()]);
            report($exception);
            return back()->withErrors(['live' => $exception->getMessage()]);
        }
    }

    public function control(): View { return view('play.control', ['logs' => ActivityLog::with('user')->latest()->paginate(30), 'imports' => VideoImport::latest()->get(), 'youtube' => YouTubeConnection::where('user_id', auth()->id())->first(), 'liveRun' => LiveRun::latest('id')->first()]); }

    private function stats(): array { return ['videos' => Video::count(), 'pending' => Video::whereIn('editorial_status', ['pending', 'reviewing'])->count(), 'families' => Video::whereNotNull('family')->distinct('family')->count('family'), 'duration' => Video::sum('duration_minutes')]; }
    private function log(string $action, string $detail, object $subject = null): void { ActivityLog::create(['user_id' => auth()->id(), 'action' => $action, 'detail' => $detail, 'subject_type' => $subject ? $subject::class : null, 'subject_id' => $subject?->getKey()]); }
}
