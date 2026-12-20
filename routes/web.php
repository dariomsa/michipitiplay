<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\CortinillaController;
use App\Http\Controllers\PlayController;
use App\Http\Controllers\YouTubeOAuthController;
use Illuminate\Support\Facades\Route;

Route::get('/login', [AuthController::class, 'create'])->name('login');
Route::post('/login', [AuthController::class, 'store'])->name('login.store');
Route::post('/logout', [AuthController::class, 'destroy'])->middleware('auth')->name('logout');

Route::middleware('auth')->group(function () {
    Route::get('/', fn () => redirect()->route('biblioteca'));
    Route::get('/inicio', [PlayController::class, 'home'])->name('inicio');
    Route::get('/biblioteca', [PlayController::class, 'library'])->name('biblioteca');
    Route::get('/ingesta', [PlayController::class, 'ingest'])->name('ingesta');
    Route::post('/ingesta/enlaces', [PlayController::class, 'ingestLinks'])->name('ingesta.links');
    Route::post('/ingesta/csv', [PlayController::class, 'ingestCsv'])->name('ingesta.csv');
    Route::get('/revision', [PlayController::class, 'review'])->name('revision');
    Route::put('/videos/{video}', [PlayController::class, 'updateVideo'])->name('videos.update');
    Route::put('/videos/{video}/revision', [PlayController::class, 'updateReview'])->name('videos.review');
    Route::post('/videos/{video}/media/sync', [PlayController::class, 'syncMedia'])->name('videos.media.sync');
    Route::get('/parrilla', [PlayController::class, 'schedule'])->name('parrilla');
    Route::get('/cortinillas', [CortinillaController::class, 'index'])->name('cortinillas');
    Route::post('/cortinillas', [CortinillaController::class, 'store'])->name('cortinillas.store');
    Route::patch('/cortinillas/{cortinilla}/toggle', [CortinillaController::class, 'toggle'])->name('cortinillas.toggle');
    Route::delete('/cortinillas/{cortinilla}', [CortinillaController::class, 'destroy'])->name('cortinillas.destroy');
    Route::post('/parrilla', [PlayController::class, 'addSlot'])->name('parrilla.store');
    Route::post('/parrilla/live/prepare', [PlayController::class, 'prepareLive'])->name('parrilla.live.prepare');
    Route::get('/control', [PlayController::class, 'control'])->name('control');
    Route::post('/control/live/start-private', [PlayController::class, 'startPrivateTest'])->name('control.live.start-private');
    Route::post('/control/live/pause', [PlayController::class, 'pauseLive'])->name('control.live.pause');
    Route::post('/control/live/finalize', [PlayController::class, 'finalizeLive'])->name('control.live.finalize');
    Route::post('/control/live/diagnose', [PlayController::class, 'diagnoseLive'])->name('control.live.diagnose');
    Route::get('/youtube/connect', [YouTubeOAuthController::class, 'connect'])->name('youtube.connect');
    Route::get('/youtube/callback', [YouTubeOAuthController::class, 'callback'])->name('youtube.callback');
    Route::post('/youtube/test', [YouTubeOAuthController::class, 'test'])->name('youtube.test');
    Route::delete('/youtube/disconnect', [YouTubeOAuthController::class, 'disconnect'])->name('youtube.disconnect');
});
