<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('video_imports', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->nullable()->constrained()->nullOnDelete();
            $table->string('kind', 20);
            $table->string('original_filename')->nullable();
            $table->string('path')->nullable();
            $table->unsignedInteger('rows_count')->default(0);
            $table->json('mapping')->nullable();
            $table->timestamps();
        });

        Schema::create('videos', function (Blueprint $table) {
            $table->id();
            $table->string('youtube_id', 11)->unique();
            $table->string('original_group')->nullable();
            $table->text('original_title')->nullable();
            $table->text('original_url');
            $table->string('original_date')->nullable();
            $table->decimal('duration_minutes', 10, 2)->nullable();
            $table->unsignedBigInteger('views')->nullable();
            $table->decimal('watch_hours', 14, 4)->nullable();
            $table->text('original_status')->nullable();
            $table->string('editorial_title')->nullable();
            $table->string('family')->nullable();
            $table->text('synopsis')->nullable();
            $table->text('tags')->nullable();
            $table->unsignedInteger('confirmed_duration')->nullable();
            $table->string('freshness')->default('Pendiente');
            $table->string('quality')->default('Pendiente');
            $table->string('rights')->default('Pendiente');
            $table->string('commercial')->default('Pendiente');
            $table->text('restrictions')->nullable();
            $table->text('asset')->nullable();
            $table->text('notes')->nullable();
            $table->string('editorial_status')->default('pending');
            $table->foreignId('video_import_id')->nullable()->constrained()->nullOnDelete();
            $table->timestamps();
        });

        Schema::create('video_reviews', function (Blueprint $table) {
            $table->id();
            $table->foreignId('video_id')->constrained()->cascadeOnDelete();
            $table->string('mode', 10);
            $table->string('decision')->default('pending');
            $table->string('reviewer')->nullable();
            $table->text('reason')->nullable();
            $table->timestamp('reviewed_at')->nullable();
            $table->timestamps();
            $table->unique(['video_id', 'mode']);
        });

        Schema::create('schedule_slots', function (Blueprint $table) {
            $table->id();
            $table->uuid('slot_key')->unique();
            $table->foreignId('video_id')->constrained()->cascadeOnDelete();
            $table->string('mode', 10);
            $table->dateTime('starts_at');
            $table->unsignedInteger('seconds');
            $table->boolean('estimated')->default(false);
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
            $table->index(['mode', 'starts_at']);
        });

        Schema::create('promos', function (Blueprint $table) {
            $table->id();
            $table->string('title');
            $table->text('url');
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
        });

        Schema::create('activity_logs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->nullable()->constrained()->nullOnDelete();
            $table->string('action');
            $table->text('detail')->nullable();
            $table->string('subject_type')->nullable();
            $table->unsignedBigInteger('subject_id')->nullable();
            $table->json('metadata')->nullable();
            $table->timestamps();
            $table->index(['subject_type', 'subject_id']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('activity_logs');
        Schema::dropIfExists('promos');
        Schema::dropIfExists('schedule_slots');
        Schema::dropIfExists('video_reviews');
        Schema::dropIfExists('videos');
        Schema::dropIfExists('video_imports');
    }
};
