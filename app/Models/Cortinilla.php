<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;

class Cortinilla extends Model
{
    protected $guarded = [];

    protected $casts = [
        'duration_seconds' => 'integer',
        'active' => 'boolean',
        'approved_live' => 'boolean',
    ];

    public function uploader(): BelongsTo
    {
        return $this->belongsTo(User::class, 'uploaded_by');
    }

    public function liveRuns(): BelongsToMany
    {
        return $this->belongsToMany(LiveRun::class, 'live_run_cortinilla')->withPivot('position')->orderBy('position');
    }

    public function durationLabel(): string
    {
        return gmdate('i:s', $this->duration_seconds);
    }
}
