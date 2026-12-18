<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::table('live_runs', function (Blueprint $table): void {
            $table->string('youtube_lifecycle')->nullable()->after('status');
            $table->string('stream_status')->nullable()->after('youtube_lifecycle');
            $table->string('health_status')->nullable()->after('stream_status');
            $table->text('youtube_error')->nullable()->after('error');
            $table->string('ffmpeg_log_path')->nullable()->after('ffmpeg_pid');
        });
    }

    public function down(): void
    {
        Schema::table('live_runs', function (Blueprint $table): void {
            $table->dropColumn(['youtube_lifecycle', 'stream_status', 'health_status', 'youtube_error', 'ffmpeg_log_path']);
        });
    }
};
