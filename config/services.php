<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Third Party Services
    |--------------------------------------------------------------------------
    |
    | This file is for storing the credentials for third party services such
    | as Mailgun, Postmark, AWS and more. This file provides the de facto
    | location for this type of information, allowing packages to have
    | a conventional file to locate the various service credentials.
    |
    */

    'postmark' => [
        'key' => env('POSTMARK_API_KEY'),
    ],

    'resend' => [
        'key' => env('RESEND_API_KEY'),
    ],

    'ses' => [
        'key' => env('AWS_ACCESS_KEY_ID'),
        'secret' => env('AWS_SECRET_ACCESS_KEY'),
        'region' => env('AWS_DEFAULT_REGION', 'us-east-1'),
    ],

    'slack' => [
        'notifications' => [
            'bot_user_oauth_token' => env('SLACK_BOT_USER_OAUTH_TOKEN'),
            'channel' => env('SLACK_BOT_USER_DEFAULT_CHANNEL'),
        ],
    ],

    'youtube' => [
        'client_id' => env('YOUTUBE_CLIENT_ID'),
        'client_secret' => env('YOUTUBE_CLIENT_SECRET'),
        'redirect_uri' => env('YOUTUBE_REDIRECT_URI'),
        'scope' => env('YOUTUBE_SCOPE', 'https://www.googleapis.com/auth/youtube.force-ssl'),
        'authorization_url' => 'https://accounts.google.com/o/oauth2/v2/auth',
        'token_url' => 'https://oauth2.googleapis.com/token',
        'api_url' => 'https://youtube.googleapis.com/youtube/v3',
    ],

    'michipiti_live' => [
        'systemd_unit' => env('MICHIPITI_LIVE_SYSTEMD_UNIT', 'michipiti-play-live'),
    ],

    'yt_dlp' => [
        'binary' => env('YTDLP_BIN', 'yt-dlp'),
        'format' => env('YTDLP_FORMAT', 'bestvideo+bestaudio/best'),
        'timeout' => (int) env('YTDLP_TIMEOUT', 21600),
        'js_runtime' => env('YTDLP_JS_RUNTIME', 'node'),
        'remote_components' => env('YTDLP_REMOTE_COMPONENTS', 'ejs:github'),
        'player_client' => env('YTDLP_PLAYER_CLIENT', 'web_embedded'),
    ],

];
