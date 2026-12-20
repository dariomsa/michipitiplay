@extends('layouts.play', ['title' => 'Cortinillas'])
@section('content')
<div class="page-head">
    <div><h1>Cortinillas</h1><p>Administra piezas locales MP4 para insertar entre los videos de cada Live.</p></div>
</div>

<div class="stack">
    <section class="panel panel-body stack">
        <h2>Agregar cortinilla</h2>
        <form method="POST" action="{{ route('cortinillas.store') }}" enctype="multipart/form-data" class="stack">
            @csrf
            <div class="grid-two">
                <label class="control"><span>Nombre</span><input name="name" value="{{ old('name') }}" required maxlength="255"></label>
                <label class="control"><span>Familia editorial</span><select name="family"><option value="">Sin familia</option>@foreach($families as $family)<option value="{{ $family }}" @selected(old('family') === $family)>{{ $family }}</option>@endforeach</select></label>
            </div>
            <label class="control"><span>Descripción</span><textarea name="description" rows="3" maxlength="4000">{{ old('description') }}</textarea></label>
            <label class="control"><span>Archivo MP4</span><input type="file" name="file" accept="video/mp4,.mp4" required></label>
            <div class="actions"><button class="btn primary" type="submit">Subir cortinilla</button><span class="hint">La duración se obtiene automáticamente y queda aprobada para Live.</span></div>
        </form>
    </section>

    <section class="panel">
        <div class="panel-head"><h2>Catálogo de cortinillas</h2><span class="hint">{{ $cortinillas->count() }} piezas</span></div>
        <div class="table-wrap"><table class="catalog-table"><thead><tr><th>ID</th><th>Nombre</th><th>Familia editorial</th><th>Duración</th><th>Estado</th><th>Live</th><th>Archivo</th><th>Acciones</th></tr></thead><tbody>
        @forelse($cortinillas as $cortinilla)
            <tr><td class="num"><strong>{{ $cortinilla->id }}</strong></td><td class="video-cell"><strong>{{ $cortinilla->name }}</strong><small>{{ $cortinilla->description ?: 'Sin descripción' }}</small></td><td class="family">{{ $cortinilla->family ?: 'Sin familia' }}</td><td class="num">{{ $cortinilla->durationLabel() }}</td><td><span class="pill {{ $cortinilla->active ? 'reviewed' : 'rejected' }}">{{ $cortinilla->active ? 'Activa' : 'Inactiva' }}</span></td><td><span class="pill reviewed">Aprobada</span></td><td class="media-file">{{ basename($cortinilla->path) }}</td><td><div class="actions"><form method="POST" action="{{ route('cortinillas.toggle', $cortinilla) }}">@csrf @method('PATCH')<button class="btn small" type="submit">{{ $cortinilla->active ? 'Desactivar' : 'Activar' }}</button></form><form method="POST" action="{{ route('cortinillas.destroy', $cortinilla) }}" onsubmit="return confirm('¿Eliminar esta cortinilla?')">@csrf @method('DELETE')<button class="btn small danger" type="submit">Eliminar</button></form></div></td></tr>
        @empty
            <tr><td colspan="8" class="empty">Todavía no hay cortinillas cargadas.</td></tr>
        @endforelse
        </tbody></table></div>
    </section>
</div>
@endsection
