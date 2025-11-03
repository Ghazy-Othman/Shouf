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
    // ...
    'tag_suggester' => [
        'url' => env('TAG_SUGGESTER_URL', 'http://127.0.0.1:8000/check-tag'),
    ],

    //
    'picpurify' => [
        'key' => env('PICPURIFY_API_KEY'),
        'task' => "porn_moderation,suggestive_nudity_moderation,gore_moderation,weapon_moderation,drug_moderation,hate_sign_moderation,obscene_gesture_moderation",
        'url' => env("PICPURIFY_API_URL")
    ],

    'sightengine' => [
        'url' => env("SIGHTENGINE_API_URL", 'https://api.sightengine.com/1.0/text/check.json'),
        'mode' => env("SIGHTENGINE_MODE", "ml"),
        'user'   => env('SIGHTENGINE_USER'),
        'secret' => env('SIGHTENGINE_SECRET'),
        'models' => env('SIGHTENGINE_MODELS', 'general,self-harm'),
        'threshold' => env('SIGHTENGINE_THRESHOLD', 0.60),
    ],

    //
    'postmark' => [
        'token' => env('POSTMARK_TOKEN'),
    ],

    'resend' => [
        'key' => env('RESEND_KEY'),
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

];
