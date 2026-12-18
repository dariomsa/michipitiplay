<?php
namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Video extends Model
{
    protected $guarded = [];
    protected $casts = ['duration_minutes' => 'decimal:2', 'watch_hours' => 'decimal:4', 'media_synced_at' => 'datetime'];
    public function import(): BelongsTo { return $this->belongsTo(VideoImport::class, 'video_import_id'); }
    public function reviews(): HasMany { return $this->hasMany(VideoReview::class); }
    public function slots(): HasMany { return $this->hasMany(ScheduleSlot::class); }
    public function review(string $mode): ?VideoReview { return $this->reviews->firstWhere('mode', $mode); }
    public function durationSeconds(): ?int { return $this->confirmed_duration ?: ($this->duration_minutes ? (int) round((float) $this->duration_minutes * 60) : null); }
    public function title(): string { return $this->editorial_title ?: ($this->original_title ?: 'Título por verificar'); }
    public function mediaStatusLabel(): string
    {
        return ['available' => 'Disponible', 'syncing' => 'Sincronizando', 'error' => 'Error', 'unavailable' => 'Sin sincronizar'][$this->media_status ?: 'unavailable'];
    }
    public function mediaStatusClass(): string { return $this->media_status === 'available' ? 'reviewed' : ($this->media_status === 'error' ? 'rejected' : ''); }
}
