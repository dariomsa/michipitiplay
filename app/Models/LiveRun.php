<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class LiveRun extends Model
{
    protected $guarded = [];
    protected $casts = ['prepared_at' => 'datetime', 'started_at' => 'datetime', 'scheduled_start_at' => 'datetime', 'stream_name' => 'encrypted'];
}
