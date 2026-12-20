<?php

namespace App\Http\Controllers;

use App\Models\Cortinilla;
use App\Models\ActivityLog;
use App\Models\EditorialFamily;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\View\View;
use Symfony\Component\Process\Process;
use Throwable;

class CortinillaController extends Controller
{
    public function index(): View
    {
        return view('play.cortinillas', [
            'cortinillas' => Cortinilla::with('uploader')->latest()->get(),
            'families' => EditorialFamily::where('active', true)->orderBy('sort_order')->pluck('name'),
        ]);
    }

    public function store(Request $request): RedirectResponse
    {
        $data = $request->validate([
            'name' => ['required', 'string', 'max:255'],
            'description' => ['nullable', 'string', 'max:4000'],
            'family' => ['nullable', 'string', 'max:120', 'exists:editorial_families,name'],
            'file' => ['required', 'file', 'mimes:mp4', 'max:512000'],
        ]);

        $file = $request->file('file');
        $path = $file->store('cortinillas');
        try {
            $duration = $this->duration(Storage::disk('local')->path($path));
        } catch (Throwable $exception) {
            Storage::disk('local')->delete($path);
            return back()->withErrors(['file' => 'No se pudo leer la duración del MP4. Verifica que el archivo sea válido.'])->withInput();
        }

        $cortinilla = Cortinilla::create([
            'name' => $data['name'],
            'description' => $data['description'] ?? null,
            'family' => $data['family'] ?? null,
            'path' => $path,
            'duration_seconds' => $duration,
            'active' => true,
            'approved_live' => true,
            'uploaded_by' => $request->user()->id,
        ]);

        ActivityLog::create(['user_id' => $request->user()->id, 'action' => 'Cortinilla creada', 'detail' => $cortinilla->name, 'subject_type' => Cortinilla::class, 'subject_id' => $cortinilla->id]);
        return back()->with('success', 'Cortinilla cargada y aprobada para Live.');
    }

    public function toggle(Cortinilla $cortinilla): RedirectResponse
    {
        $cortinilla->update(['active' => ! $cortinilla->active]);
        return back()->with('success', $cortinilla->active ? 'Cortinilla activada.' : 'Cortinilla desactivada.');
    }

    public function destroy(Cortinilla $cortinilla): RedirectResponse
    {
        Storage::disk('local')->delete($cortinilla->path);
        $name = $cortinilla->name;
        $cortinilla->delete();
        return back()->with('success', "Cortinilla eliminada: {$name}.");
    }

    private function duration(string $path): int
    {
        $process = new Process(['ffprobe', '-v', 'error', '-show_entries', 'format=duration', '-of', 'default=noprint_wrappers=1:nokey=1', $path]);
        $process->setTimeout(30);
        $process->run();
        $seconds = trim($process->getOutput());
        if ($process->getExitCode() !== 0 || ! is_numeric($seconds) || (float) $seconds <= 0) throw new \RuntimeException('Duración inválida.');
        return (int) ceil((float) $seconds);
    }
}
