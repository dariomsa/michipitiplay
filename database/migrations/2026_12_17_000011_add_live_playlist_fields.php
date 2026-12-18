<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('live_runs', function (Blueprint $table): void {
            $table->string('title')->nullable()->after('items_count');
            $table->text('description')->nullable()->after('title');
            $table->dateTime('scheduled_start_at')->nullable()->after('description');
            $table->unsignedInteger('duration_minutes')->nullable()->after('scheduled_start_at');
        });

        Schema::table('schedule_slots', function (Blueprint $table): void {
            $table->foreignId('live_run_id')->nullable()->after('video_id')->constrained('live_runs')->nullOnDelete();
            $table->index(['live_run_id', 'starts_at']);
        });
    }

    public function down(): void
    {
        Schema::table('schedule_slots', function (Blueprint $table): void {
            $table->dropForeign(['live_run_id']);
            $table->dropIndex(['live_run_id', 'starts_at']);
            $table->dropColumn('live_run_id');
        });

        Schema::table('live_runs', function (Blueprint $table): void {
            $table->dropColumn(['title', 'description', 'scheduled_start_at', 'duration_minutes']);
        });
    }
};
