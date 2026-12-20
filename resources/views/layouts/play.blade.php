<!doctype html>
<html lang="es-EC">
<head>
    <meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="robots" content="noindex,nofollow"><title>{{ $title ?? 'Michipiti Play' }} · Administrador audiovisual</title>
    @vite(['resources/css/play.css', 'resources/css/pagination.css', 'resources/css/drawer.css', 'resources/js/play.js'])
</head>
<body>
<a class="skip" href="#main">Saltar al contenido</a>
<div class="shell">
<aside class="sidebar" aria-label="Menú del administrador">
    <a class="brand" href="{{ route('biblioteca') }}"><span class="brand-mark">▶</span><span class="brand-text"><strong>Michipiti Play</strong><small>Laboratorio de EL COMERCIO</small></span></a>
    <nav aria-label="Secciones">
        @foreach([['inicio','Inicio','⌂'],['biblioteca','Biblioteca','▤'],['ingesta','Ingesta','＋'],['revision','Revisión','✓'],['parrilla','Parrilla','▦'],['cortinillas','Cortinillas','▥'],['control','Control','◎']] as [$route,$label,$icon])
            <a href="{{ route($route) }}" @class(['active' => request()->routeIs($route)])><span class="nav-icon">{{ $icon }}</span>{{ $label }}</a>
        @endforeach
    </nav>
    <div class="side-foot"><span class="side-dot"></span><div><strong>Entorno de prueba</strong><span id="storage-side">Catálogo persistente</span></div></div>
</aside>
<div class="workspace">
<header class="topbar"><span>{{ $title ?? 'Biblioteca' }}</span><span class="build">Laboratorio audiovisual <strong>0.1</strong><form method="POST" action="{{ route('logout') }}" class="logout">@csrf<button type="submit">Salir</button></form></span></header>
<main id="main" tabindex="-1">@if(session('success'))<p class="banner success">{{ session('success') }}</p>@endif @if($errors->any())<p class="banner error">{{ $errors->first() }}</p>@endif @yield('content')</main>
</div></div>
</body></html>
