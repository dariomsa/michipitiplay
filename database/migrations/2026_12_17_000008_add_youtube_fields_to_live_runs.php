<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::table('live_runs', function (Blueprint $table): void {
            $table->string('broadcast_id')->nullable()->after('items_count');
            $table->string('stream_id')->nullable()->after('broadcast_id');
            $table->string('ingestion_address')->nullable()->after('stream_id');
            $table->text('stream_name')->nullable()->after('ingestion_address');
            $table->unsignedBigInteger('ffmpeg_pid')->nullable()->after('stream_name');
            $table->text('error')->nullable()->after('ffmpeg_pid');
        });
    }

    public function down(): void
    {
        Schema::table('live_runs', function (Blueprint $table): void {
            $table->dropColumn(['broadcast_id', 'stream_id', 'ingestion_address', 'stream_name', 'ffmpeg_pid', 'error']);
        });
    }
};
