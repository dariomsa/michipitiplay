@extends('layouts.play', ['title' => 'Inicio'])
@section('content')
<div class="page-head"><div><h1>Inicio</h1><p>Resumen del laboratorio audiovisual de EL COMERCIO.</p></div></div>
<div class="stats"><div class="panel stat"><span>Videos en biblioteca</span><strong>{{ $stats['videos'] }}</strong><small>Catálogo de trabajo</small></div><div class="panel stat"><span>Revisión editorial abierta</span><strong>{{ $stats['pending'] }}</strong><small>Pendientes o en revisión</small></div><div class="panel stat"><span>Familias editoriales</span><strong>{{ $stats['families'] }}</strong><small>Según la clasificación actual</small></div><div class="panel stat"><span>Duración del catálogo</span><strong>≈ {{ number_format((float)$stats['duration'], 0) }}</strong><small>Minutos cargados</small></div></div>
<section class="panel panel-body stack"><h2>Flujo de trabajo</h2><p class="hint">Agrega candidatos, completa sus fichas, registra las revisiones editoriales y organiza una parrilla Live.</p><div class="actions"><a class="btn primary" href="{{ route('biblioteca') }}">Abrir biblioteca</a><a class="btn" href="{{ route('ingesta') }}">Agregar videos</a></div></section>
@endsection
