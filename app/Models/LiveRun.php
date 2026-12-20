<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;
use Illuminate\Database\Eloquent\Relations\HasMany;

class LiveRun extends Model
{
    protected $guarded = [];
    protected $casts = ['prepared_at' => 'datetime', 'started_at' => 'datetime', 'scheduled_start_at' => 'datetime', 'duration_seconds' => 'integer', 'stream_name' => 'encrypted'];

    public function cortinillas(): BelongsToMany
    {
        return $this->belongsToMany(Cortinilla::class, 'live_run_cortinilla')->withPivot('position')->orderBy('position');
    }

    public function items(): HasMany
    {
        return $this->hasMany(LiveRunItem::class)->orderBy('position');
    }

    public function slots(): HasMany
    {
        return $this->hasMany(ScheduleSlot::class)->orderBy('starts_at');
    }
}
