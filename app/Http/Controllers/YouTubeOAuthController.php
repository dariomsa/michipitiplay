<?php

namespace App\Http\Controllers;

use App\Models\ActivityLog;
use App\Services\YouTubeService;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;
use Throwable;

class YouTubeOAuthController extends Controller
{
    public function connect(YouTubeService $youtube): RedirectResponse
    {
        return redirect()->away($youtube->authorizationUrl());
    }

    public function callback(Request $request, YouTubeService $youtube): RedirectResponse
    {
        $expected = (string) $request->session()->pull('youtube.oauth_state');
        $received = (string) $request->query('state');
        if (! $expected || ! $received || ! hash_equals($expected, $received)) abort(419, 'La sesión OAuth expiró o no es válida.');
        if ($request->filled('error')) return redirect()->route('control')->withErrors(['youtube' => 'La autorización de YouTube fue cancelada.']);

        try {
            $connection = $youtube->completeAuthorization($request->string('code')->toString());
            ActivityLog::create(['user_id' => $request->user()->id, 'action' => 'YouTube conectado', 'detail' => 'Canal identificado: ' . ($connection->channel_title ?: 'Sin nombre')]);
            return redirect()->route('control')->with('success', 'YouTube conectado correctamente.');
        } catch (Throwable $exception) {
            Log::warning('Falló la conexión OAuth de YouTube.', ['user_id' => $request->user()->id, 'exception' => $exception::class]);
            return redirect()->route('control')->withErrors(['youtube' => 'No fue posible conectar YouTube. Revisa las credenciales y vuelve a intentarlo.']);
        }
    }

    public function test(Request $request, YouTubeService $youtube): RedirectResponse
    {
        try {
            $channel = $youtube->testConnection();
            ActivityLog::create(['user_id' => $request->user()->id, 'action' => 'Conexión YouTube probada', 'detail' => 'Canal verificado: ' . ($channel['snippet']['title'] ?? 'Sin nombre')]);
            return back()->with('success', 'Conexión correcta: ' . ($channel['snippet']['title'] ?? 'canal identificado') . '.');
        } catch (Throwable $exception) {
            Log::warning('Falló la prueba de conexión de YouTube.', ['user_id' => $request->user()->id, 'exception' => $exception::class]);
            return back()->withErrors(['youtube' => 'La conexión de YouTube no pudo verificarse.']);
        }
    }

    public function disconnect(Request $request): RedirectResponse
    {
        $connection = $request->user()->youtubeConnection;
        if ($connection) {
            $connection->delete();
            ActivityLog::create(['user_id' => $request->user()->id, 'action' => 'YouTube desconectado', 'detail' => 'Se eliminaron las credenciales almacenadas de esta cuenta.']);
        }
        return back()->with('success', 'YouTube desconectado.');
    }
}
