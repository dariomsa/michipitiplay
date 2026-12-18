<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
class VideoImport extends Model { protected $guarded = []; protected $casts = ['mapping' => 'array']; public function videos(): HasMany { return $this->hasMany(Video::class); } }
