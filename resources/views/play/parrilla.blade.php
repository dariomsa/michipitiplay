@extends('layouts.play', ['title' => 'Parrilla'])
@section('content')
<div class="page-head">
    <div><h1>Parrilla</h1><p>Organiza una emisión Live en hora de Ecuador continental.</p></div>
</div>

<div class="stack">
    @if(session('success'))<p class="banner success">{{ session('success') }}</p>@endif
    @if($errors->any())<p class="banner error">{{ $errors->first() }}</p>@endif
    <p class="banner warn">Los videos deben estar aprobados para Live, tener duración registrada y contar con archivo sincronizado.</p>

    <section class="panel panel-body stack">
        <h2>Crear parrilla</h2>
        <form method="POST" action="{{ route('parrilla.store') }}" id="playlist-form" class="stack">
            @csrf
            <div class="grid-two">
                <label class="control"><span>Fecha inicial</span><input type="datetime-local" name="starts_at" value="{{ old('starts_at') }}" required></label>
                <label class="control"><span>Modalidad</span><select disabled><option>Live</option></select></label>
                <label class="control"><span>Vista</span><select disabled><option>Día</option></select></label>
                <label class="control"><span>Duración (min)</span><input type="number" name="duration_minutes" min="1" max="10080" value="{{ old('duration_minutes') }}" required></label>
            </div>

            <section class="panel panel-body stack">
                <div class="panel-head" style="padding:0">
                    <h2>Agregar video</h2>
                    <span class="hint">Selecciona varios en el orden de reproducción</span>
                </div>
                <label class="control"><span>Familia</span><select id="family-filter"><option value="">Todas las familias</option>@foreach($families as $family)<option value="{{ $family }}">{{ $family }}</option>@endforeach</select></label>
                <div id="playlist-videos" class="stack">
                    @forelse($videos as $video)
                        <label class="panel panel-body playlist-video" data-family="{{ $video->family }}">
                            <span class="actions"><input class="playlist-video-choice" type="checkbox" data-video-id="{{ $video->id }}"><strong>{{ $video->title() }}</strong></span>
                            <small class="muted">{{ $video->family ?: 'Sin clasificar' }} · {{ gmdate('i:s', $video->durationSeconds()) }}</small>
                        </label>
                    @empty
                        <p class="empty">No hay videos aprobados para Live.</p>
                    @endforelse
                </div>
                <div id="selected-video-ids"></div>
                <input type="hidden" name="title" id="playlist-title-value">
                <input type="hidden" name="description" id="playlist-description-value">
            </section>
            <section class="panel panel-body stack">
                <div class="panel-head" style="padding:0"><h2>Agregar cortinillas</h2><span class="hint">Se insertará una después de cada video, en orden</span></div>
                <div id="playlist-curtain-list" class="stack">
                    @forelse($cortinillas as $cortinilla)
                        <label class="panel panel-body playlist-curtain"><span class="actions"><input class="playlist-curtain-choice" type="checkbox" data-curtain-id="{{ $cortinilla->id }}"><strong>{{ $cortinilla->name }}</strong></span><small class="muted">{{ $cortinilla->family ?: 'Sin familia' }} · {{ $cortinilla->durationLabel() }}</small></label>
                    @empty
                        <p class="empty">No hay cortinillas activas aprobadas para Live.</p>
                    @endforelse
                </div>
                <div id="selected-curtain-ids"></div>
            </section>
            <div class="actions"><button class="btn primary" type="button" id="open-playlist-dialog">Agregar parrilla</button></div>
        </form>
    </section>

    <section class="panel">
        <div class="panel-head"><h2>Programación</h2><span class="hint">{{ $slots->count() }} videos · {{ $runs->count() }} parrillas</span></div>
        <div>
        @forelse($runs as $run)
            @php($active = in_array($run->status, ['checking', 'streaming'], true))
            @php($paused = $run->status === 'paused')
            @php($finished = in_array($run->status, ['finalized', 'stopped'], true))
            @php($statusLabel = $finished ? 'Finalizada' : ($paused ? 'Pausada' : ($active ? 'En vivo' : 'Programada')))
            <details class="schedule-run">
                <summary>
                    <span class="schedule-run-title">
                        <strong>{{ $run->title ?: 'Parrilla sin título' }}</strong>
                        <small>{{ optional($run->scheduled_start_at)->format('d/m/Y H:i') ?: 'Sin fecha' }} · {{ $run->slots->count() }} {{ $run->slots->count() === 1 ? 'video' : 'videos' }}</small>
                    </span>
                    <span class="schedule-run-meta"><span class="pill {{ $finished ? 'reviewed' : ($paused ? '' : 'demo') }}">{{ $statusLabel }}</span><span class="muted">LIVE</span></span>
                </summary>
                <div class="schedule-run-body">
                    <div class="schedule-run-actions">
                        <div class="actions">
                            <form method="POST" action="{{ route('control.live.start-private') }}">@csrf<input type="hidden" name="run_id" value="{{ $run->id }}"><button class="btn small" type="submit" title="Iniciar o reanudar" @disabled($active || $finished)>▶️</button></form>
                            <form method="POST" action="{{ route('control.live.pause') }}">@csrf<input type="hidden" name="run_id" value="{{ $run->id }}"><button class="btn small" type="submit" title="Pausar señal" @disabled(! $active)>⏸️</button></form>
                            <form method="POST" action="{{ route('control.live.finalize') }}">@csrf<input type="hidden" name="run_id" value="{{ $run->id }}"><button class="btn small" type="submit" title="Finalizar emisión" @disabled(! $active && ! $paused)>⏹️</button></form>
                        </div>
                    </div>
                    <div class="table-wrap"><table class="schedule-table"><thead><tr><th>Inicio → fin</th><th>Video</th><th>Modalidad</th><th>Estado</th></tr></thead><tbody>
                    @forelse($run->slots as $slot)
                        <tr><td>{{ $slot->starts_at->format('d/m/Y H:i') }} → {{ $slot->endsAt() }}</td><td>{{ $slot->video->title() }}</td><td>LIVE</td><td><span class="pill {{ $finished ? 'reviewed' : ($paused ? '' : 'demo') }}">{{ $statusLabel }}</span></td></tr>
                    @empty
                        <tr><td colspan="4" class="empty">Esta parrilla no tiene videos asociados.</td></tr>
                    @endforelse
                    </tbody></table></div>
                </div>
            </details>
        @empty
            <p class="empty">Sin parrillas programadas.</p>
        @endforelse
        </div>
    </section>
</div>

<dialog id="playlist-dialog">
    <div class="panel panel-body stack">
        <h2>Datos de la parrilla</h2>
        <p class="hint">Estos datos se enviarán a YouTube Live.</p>
        <label class="control"><span>Título</span><input id="playlist-title" name="title" maxlength="255" required></label>
        <label class="control"><span>Descripción</span><textarea id="playlist-description" name="description" rows="4" maxlength="5000" required></textarea></label>
        <div class="actions"><button class="btn" type="button" id="cancel-playlist">Cancelar</button><button class="btn primary" type="button" id="accept-playlist">Aceptar</button></div>
    </div>
</dialog>
@endsection
