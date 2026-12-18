<?php

namespace Tests\Feature;

use App\Models\User;
use App\Models\YouTubeConnection;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Storage;
use Tests\TestCase;

class YouTubeOAuthTest extends TestCase
{
    use RefreshDatabase;

    public function test_oauth_callback_stores_channel_and_tokens_without_exposing_them(): void
    {
        config()->set('services.youtube.client_id', 'test-client');
        config()->set('services.youtube.client_secret', 'test-secret');
        config()->set('services.youtube.redirect_uri', 'https://hoy-ec.com/youtube/callback');
        config()->set('services.youtube.scope', 'https://www.googleapis.com/auth/youtube.force-ssl');
        $user = User::factory()->create();
        $this->actingAs($user)->get('/youtube/connect');
        $state = session('youtube.oauth_state');

        Http::fake([
            'https://oauth2.googleapis.com/token' => Http::response(['access_token' => 'access-token', 'refresh_token' => 'refresh-token', 'expires_in' => 3600, 'scope' => config('services.youtube.scope')]),
            'https://youtube.googleapis.com/youtube/v3/channels*' => Http::response(['items' => [['id' => 'UC123', 'snippet' => ['title' => 'Canal de prueba']]]]),
        ]);

        $response = $this->get('/youtube/callback?code=authorization-code&state=' . urlencode($state));
        $response->assertRedirect(route('control'));
        $this->assertDatabaseHas('youtube_connections', ['user_id' => $user->id, 'channel_id' => 'UC123', 'channel_title' => 'Canal de prueba']);
        $connection = YouTubeConnection::firstOrFail();
        $this->assertSame('access-token', $connection->access_token);
        $this->assertSame('refresh-token', $connection->refresh_token);
    }

    public function test_refresh_keeps_existing_refresh_token_when_google_omits_it(): void
    {
        $user = User::factory()->create();
        $connection = YouTubeConnection::create(['user_id' => $user->id, 'access_token' => 'old-access', 'refresh_token' => 'keep-me', 'token_expires_at' => now()->subMinute()]);
        Http::fake([
            'https://oauth2.googleapis.com/token' => Http::response(['access_token' => 'new-access', 'expires_in' => 3600]),
            'https://youtube.googleapis.com/youtube/v3/channels*' => Http::response(['items' => [['id' => 'UC123', 'snippet' => ['title' => 'Canal de prueba']]]]),
        ]);

        $this->actingAs($user)->post('/youtube/test')->assertRedirect();
        $connection->refresh();
        $this->assertSame('new-access', $connection->access_token);
        $this->assertSame('keep-me', $connection->refresh_token);
    }

    public function test_oauth_callback_rejects_invalid_state(): void
    {
        $user = User::factory()->create();
        $this->actingAs($user)->withSession(['youtube.oauth_state' => 'expected-state'])->get('/youtube/callback?code=abc&state=wrong')->assertStatus(419);
    }

    public function test_link_ingest_fetches_youtube_metadata(): void
    {
        $user = User::factory()->create();
        YouTubeConnection::create(['user_id' => $user->id, 'access_token' => 'access', 'refresh_token' => 'refresh', 'token_expires_at' => now()->addHour()]);
        Http::fake([
            'https://youtube.googleapis.com/youtube/v3/videos*' => Http::response(['items' => [[
                'snippet' => ['title' => 'Aerografías', 'publishedAt' => '2026-12-17T10:00:00Z', 'categoryId' => '25', 'liveBroadcastContent' => 'none'],
                'contentDetails' => ['duration' => 'PT5M26S'],
                'statistics' => ['viewCount' => '1234'],
            ]]]),
        ]);

        $this->actingAs($user)->post('/ingesta/enlaces', ['links' => 'https://youtu.be/aNLySyXJowA'])
            ->assertRedirect();
        $this->assertDatabaseHas('videos', ['youtube_id' => 'aNLySyXJowA', 'original_title' => 'Aerografías', 'confirmed_duration' => 326, 'views' => 1234]);
    }

    public function test_media_sync_matches_file_by_video_title(): void
    {
        Storage::fake('local');
        $user = User::factory()->create();
        $video = \App\Models\Video::create(['youtube_id' => 'aNLySyXJowA', 'original_title' => 'Aerografías', 'original_url' => 'https://youtu.be/aNLySyXJowA']);
        Storage::disk('local')->put('videos/aerografias.mp4', 'test-video');

        $this->actingAs($user)->post(route('videos.media.sync', $video))->assertRedirect();
        $this->assertDatabaseHas('videos', ['id' => $video->id, 'media_status' => 'available', 'media_path' => 'videos/aerografias.mp4']);
    }

    public function test_live_api_creates_private_broadcast_stream_and_binding(): void
    {
        $user = User::factory()->create();
        YouTubeConnection::create(['user_id' => $user->id, 'access_token' => 'access', 'refresh_token' => 'refresh', 'token_expires_at' => now()->addHour()]);
        Http::fake([
            'https://youtube.googleapis.com/youtube/v3/liveBroadcasts*' => Http::response(['id' => 'broadcast-1']),
            'https://youtube.googleapis.com/youtube/v3/liveStreams*' => Http::response(['id' => 'stream-1', 'cdn' => ['ingestionInfo' => ['ingestionAddress' => 'rtmp://example.test/live2', 'streamName' => 'secret-key']]]),
        ]);

        $this->actingAs($user);
        $service = app(\App\Services\YouTubeService::class);
        $broadcast = $service->createPrivateBroadcast('Prueba privada', now()->utc()->addMinute()->toIso8601String());
        $stream = $service->createStream('Stream privado');
        $bound = $service->bindBroadcast($broadcast['id'], $stream['id']);

        $this->assertSame('broadcast-1', $broadcast['id']);
        $this->assertSame('stream-1', $stream['id']);
        $this->assertSame('broadcast-1', $bound['id']);
        Http::assertSentCount(3);
    }
}
