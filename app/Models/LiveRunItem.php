<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class LiveRunItem extends Model
{
    protected $guarded = [];

    protected $casts = ['position' => 'integer', 'seconds' => 'integer'];

    public function run(): BelongsTo
    {
        return $this->belongsTo(LiveRun::class, 'live_run_id');
    }

    public function video(): BelongsTo
    {
        return $this->belongsTo(Video::class);
    }

    public function cortinilla(): BelongsTo
    {
        return $this->belongsTo(Cortinilla::class);
    }
}
