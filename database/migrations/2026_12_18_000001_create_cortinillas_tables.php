<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('cortinillas', function (Blueprint $table): void {
            $table->id();
            $table->string('name');
            $table->text('description')->nullable();
            $table->string('family')->nullable();
            $table->string('path');
            $table->unsignedInteger('duration_seconds');
            $table->boolean('active')->default(true);
            $table->boolean('approved_live')->default(true);
            $table->foreignId('uploaded_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
        });

        Schema::create('live_run_cortinilla', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('live_run_id')->constrained('live_runs')->cascadeOnDelete();
            $table->foreignId('cortinilla_id')->constrained('cortinillas')->cascadeOnDelete();
            $table->unsignedInteger('position');
            $table->timestamps();
            $table->unique(['live_run_id', 'cortinilla_id']);
            $table->index(['live_run_id', 'position']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('live_run_cortinilla');
        Schema::dropIfExists('cortinillas');
    }
};
