<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
class VideoReview extends Model { protected $guarded = []; protected $casts = ['reviewed_at' => 'datetime']; public function video(): BelongsTo { return $this->belongsTo(Video::class); } }
