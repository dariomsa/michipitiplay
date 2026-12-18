<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::table('videos', function (Blueprint $table): void {
            $table->string('media_status', 20)->default('unavailable')->after('asset');
            $table->string('media_path')->nullable()->after('media_status');
            $table->timestamp('media_synced_at')->nullable()->after('media_path');
            $table->text('media_error')->nullable()->after('media_synced_at');
        });
    }

    public function down(): void
    {
        Schema::table('videos', function (Blueprint $table): void {
            $table->dropColumn(['media_status', 'media_path', 'media_synced_at', 'media_error']);
        });
    }
};
