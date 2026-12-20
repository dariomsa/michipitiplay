<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('live_run_items', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('live_run_id')->constrained('live_runs')->cascadeOnDelete();
            $table->foreignId('video_id')->nullable()->constrained('videos')->cascadeOnDelete();
            $table->foreignId('cortinilla_id')->nullable()->constrained('cortinillas')->cascadeOnDelete();
            $table->string('item_type', 20);
            $table->unsignedInteger('position');
            $table->unsignedInteger('seconds');
            $table->string('cue')->nullable();
            $table->timestamps();
            $table->index(['live_run_id', 'position']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('live_run_items');
    }
};
