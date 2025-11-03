<?php

namespace App\Services;

use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class TextModerationService
{
    protected string $apiUrl;
    protected string $user;
    protected string $secret;
    protected string $models;
    protected string $mode;

    public function __construct()
    {
        $this->apiUrl = config('services.sightengine.url');
        $this->user = config('services.sightengine.user');
        $this->mode = config('services.sightengine.mode');
        $this->secret = config('services.sightengine.secret');
        $this->models = config('services.sightengine.models', 'profanity,sexual,insult');
    }

    /**
     * Moderate text using Sightengine.
     *
     * @param string $text
     * @return array|null  // decoded json or null on failure
     */
    public function moderateText(string $text): ?array
    {

        Log::info("Proccessing ...") ;
        
        if (trim($text) === '') {
            // empty text -> nothing to moderate, return allowed response
            return ['status' => 'empty', 'allowed' => true];
        }

        $response = Http::asForm()->post($this->apiUrl, [
            'text'       => $text,
            'lang' => 'en' ,
            'mode' => $this->mode,
            'api_user'   => $this->user,
            'api_secret' => $this->secret,
            'models'     => $this->models,
        ]);

        if ($response->successful()) {
            return $response->json();
        }

        // optionally log $response->body()
        return null;
    }
}
