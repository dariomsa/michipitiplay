<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
class ScheduleSlot extends Model { protected $guarded = []; protected $casts = ['starts_at' => 'datetime', 'estimated' => 'boolean']; public function video(): BelongsTo { return $this->belongsTo(Video::class); } public function liveRun(): BelongsTo { return $this->belongsTo(LiveRun::class); } public function creator(): BelongsTo { return $this->belongsTo(User::class, 'created_by'); } public function endsAt(): string { return $this->starts_at->copy()->addSeconds($this->seconds)->toDateTimeString(); } }
