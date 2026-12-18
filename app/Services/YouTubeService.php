<?php

namespace App\Services;

use App\Models\User;
use App\Models\YouTubeConnection;
use Illuminate\Http\Client\PendingRequest;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Str;
use RuntimeException;

class YouTubeService
{
    private ?YouTubeConnection $connectionOverride = null;

    public function setConnection(YouTubeConnection $connection): self
    {
        $this->connectionOverride = $connection;
        return $this;
    }

    public function authorizationUrl(): string
    {
        $state = Str::random(64);
        session(['youtube.oauth_state' => $state]);

        return config('services.youtube.authorization_url') . '?' . http_build_query([
            'client_id' => config('services.youtube.client_id'),
            'redirect_uri' => config('services.youtube.redirect_uri'),
            'response_type' => 'code',
            'scope' => config('services.youtube.scope'),
            'access_type' => 'offline',
            'prompt' => 'consent',
            'include_granted_scopes' => 'true',
            'state' => $state,
        ]);
    }

    public function completeAuthorization(string $code): YouTubeConnection
    {
        $response = Http::asForm()->acceptJson()->timeout(15)->post(config('services.youtube.token_url'), [
            'code' => $code,
            'client_id' => config('services.youtube.client_id'),
            'client_secret' => config('services.youtube.client_secret'),
            'redirect_uri' => config('services.youtube.redirect_uri'),
            'grant_type' => 'authorization_code',
        ]);

        if ($response->failed() || ! $response->json('access_token')) {
            throw new RuntimeException('Google no devolvió un token de acceso válido.');
        }

        $token = $response->json();
        $existing = YouTubeConnection::where('user_id', auth()->id())->first();
        $connection = YouTubeConnection::updateOrCreate(
            ['user_id' => auth()->id()],
            [
                'access_token' => $token['access_token'],
                'refresh_token' => $token['refresh_token'] ?? $existing?->refresh_token,
                'token_expires_at' => now()->addSeconds((int) ($token['expires_in'] ?? 3600)),
                'scopes' => $token['scope'] ?? config('services.youtube.scope'),
            ]
        );

        $this->identifyChannel($connection);
        return $connection->fresh();
    }

    public function connection(?User $user = null): ?YouTubeConnection
    {
        return $this->connectionOverride ?: ($user ?: auth()->user())?->youtubeConnection;
    }

    public function refreshIfNeeded(YouTubeConnection $connection): YouTubeConnection
    {
        if (! $connection->tokenExpired()) return $connection;
        if (! $connection->refresh_token) throw new RuntimeException('La conexión de YouTube necesita autorización nuevamente.');

        $response = Http::asForm()->acceptJson()->timeout(15)->post(config('services.youtube.token_url'), [
            'client_id' => config('services.youtube.client_id'),
            'client_secret' => config('services.youtube.client_secret'),
            'refresh_token' => $connection->refresh_token,
            'grant_type' => 'refresh_token',
        ]);
        if ($response->failed() || ! $response->json('access_token')) {
            throw new RuntimeException('No fue posible renovar la conexión de YouTube.');
        }

        $connection->forceFill([
            'access_token' => $response->json('access_token'),
            'token_expires_at' => now()->addSeconds((int) ($response->json('expires_in') ?? 3600)),
        ])->save();
        return $connection->fresh();
    }

    public function identifyChannel(?YouTubeConnection $connection = null): array
    {
        $connection = $connection ?: $this->connection();
        if (! $connection) throw new RuntimeException('No existe una conexión de YouTube.');
        $connection = $this->refreshIfNeeded($connection);
        $data = $this->get($connection, '/channels', ['part' => 'snippet,contentDetails,statistics', 'mine' => 'true']);
        $channel = $data['items'][0] ?? null;
        if (! $channel) throw new RuntimeException('La cuenta autorizada no tiene un canal de YouTube disponible.');

        $connection->forceFill([
            'channel_id' => $channel['id'],
            'channel_title' => $channel['snippet']['title'] ?? null,
            'last_checked_at' => now(),
        ])->save();
        return $channel;
    }

    public function testConnection(): array
    {
        return $this->identifyChannel($this->connection());
    }

    public function videoMetadata(string $youtubeId): ?array
    {
        $connection = $this->connection();
        if (! $connection) throw new RuntimeException('No existe una conexión de YouTube.');

        $data = $this->get($connection, '/videos', [
            'part' => 'snippet,contentDetails,statistics',
            'id' => $youtubeId,
        ]);
        $item = $data['items'][0] ?? null;
        if (! $item) return null;

        $snippet = $item['snippet'] ?? [];
        $statistics = $item['statistics'] ?? [];
        $seconds = $this->isoDurationToSeconds($item['contentDetails']['duration'] ?? null);

        return [
            'original_title' => $snippet['title'] ?? null,
            'original_date' => isset($snippet['publishedAt']) ? substr($snippet['publishedAt'], 0, 10) : null,
            'duration_minutes' => $seconds !== null ? round($seconds / 60, 2) : null,
            'confirmed_duration' => $seconds,
            'views' => isset($statistics['viewCount']) ? (int) $statistics['viewCount'] : null,
            'original_group' => $snippet['categoryId'] ?? null,
            'original_status' => $snippet['liveBroadcastContent'] ?? null,
        ];
    }

    public function createPrivateBroadcast(string $title, string $scheduledStart, ?string $description = null): array
    {
        return $this->post('/liveBroadcasts', ['part' => 'snippet,status,contentDetails'], [
            'snippet' => array_filter(['title' => $title, 'description' => $description, 'scheduledStartTime' => $scheduledStart]),
            'status' => ['privacyStatus' => 'private', 'selfDeclaredMadeForKids' => false],
            'contentDetails' => ['enableAutoStart' => true, 'enableAutoStop' => true, 'recordFromStart' => true],
        ]);
    }

    public function createStream(string $title): array
    {
        return $this->post('/liveStreams', ['part' => 'snippet,cdn,contentDetails'], [
            'snippet' => ['title' => $title],
            'cdn' => ['frameRate' => '30fps', 'ingestionType' => 'rtmp', 'resolution' => '720p'],
            'contentDetails' => ['isReusable' => false],
        ]);
    }

    public function bindBroadcast(string $broadcastId, string $streamId): array
    {
        return $this->post('/liveBroadcasts/bind', ['part' => 'id,snippet,status,contentDetails', 'id' => $broadcastId, 'streamId' => $streamId], []);
    }

    public function liveStream(string $streamId): ?array
    {
        return $this->get($this->connectionOrFail(), '/liveStreams', ['part' => 'id,status,snippet,cdn', 'id' => $streamId])['items'][0] ?? null;
    }

    public function liveBroadcast(string $broadcastId): ?array
    {
        return $this->get($this->connectionOrFail(), '/liveBroadcasts', ['part' => 'id,status,snippet,contentDetails', 'id' => $broadcastId])['items'][0] ?? null;
    }

    public function transitionLive(string $broadcastId): array
    {
        return $this->transitionBroadcast($broadcastId, 'live');
    }

    public function transitionComplete(string $broadcastId): array
    {
        return $this->transitionBroadcast($broadcastId, 'complete');
    }

    private function transitionBroadcast(string $broadcastId, string $status): array
    {
        return $this->post('/liveBroadcasts/transition', ['part' => 'id,status,snippet,contentDetails', 'id' => $broadcastId, 'broadcastStatus' => $status], []);
    }

    private function get(YouTubeConnection $connection, string $path, array $query): array
    {
        $connection = $this->refreshIfNeeded($connection);
        $request = $this->client($connection)->get(config('services.youtube.api_url') . $path, $query);
        if ($request->status() === 401 && $connection->refresh_token) {
            $connection = $this->refreshIfNeeded($connection->forceFill(['token_expires_at' => now()->subMinute()]));
            $request = $this->client($connection)->get(config('services.youtube.api_url') . $path, $query);
        }
        if ($request->failed()) throw new RuntimeException($this->apiError($request, 'consulta'));
        return $request->json();
    }

    private function post(string $path, array $query, array $body): array
    {
        $connection = $this->connection();
        if (! $connection) throw new RuntimeException('No existe una conexión de YouTube.');
        $connection = $this->refreshIfNeeded($connection);
        $url = config('services.youtube.api_url') . $path . '?' . http_build_query($query);
        $request = $this->client($connection)->post($url, $body);
        if ($request->status() === 401 && $connection->refresh_token) {
            $connection = $this->refreshIfNeeded($connection->forceFill(['token_expires_at' => now()->subMinute()]));
            $request = $this->client($connection)->post($url, $body);
        }
        if ($request->failed()) throw new RuntimeException($this->apiError($request, 'operación Live'));
        return $request->json();
    }

    private function connectionOrFail(): YouTubeConnection
    {
        $connection = $this->connection();
        if (! $connection) throw new RuntimeException('No existe una conexión de YouTube.');
        return $this->refreshIfNeeded($connection);
    }

    private function apiError($response, string $operation): string
    {
        $reason = $response->json('error.errors.0.reason') ?: $response->json('error.status') ?: 'unknown_error';
        $message = $response->json('error.message');
        return 'YouTube rechazó la ' . $operation . ' (' . $response->status() . ': ' . $reason . ')' . ($message ? ' · ' . $message : '') . '.';
    }

    private function client(YouTubeConnection $connection): PendingRequest
    {
        return Http::acceptJson()->timeout(15)->withToken($connection->access_token);
    }

    private function isoDurationToSeconds(?string $duration): ?int
    {
        if (! $duration || ! preg_match('/^PT(?:(\d+)H)?(?:(\d+)M)?(?:(\d+)S)?$/', $duration, $parts)) return null;
        return ((int) ($parts[1] ?? 0) * 3600) + ((int) ($parts[2] ?? 0) * 60) + (int) ($parts[3] ?? 0);
    }
}
