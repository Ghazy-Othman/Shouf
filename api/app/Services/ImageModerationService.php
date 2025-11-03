<?php

namespace App\Services;

use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class ImageModerationService
{
    //
    protected string $apiKey;
    //
    protected string $task;
    //
    protected string $baseUri;

    //
    public function __construct()
    {
        $this->apiKey = config('services.picpurify.key');
        $this->task = config('services.picpurify.task');
        $this->baseUri = config('services.picpurify.url');
    }

    ///
    public function moderate(UploadedFile $image)
    {
        //
        $data = [
            'API_KEY' => $this->apiKey,
            'task' => $this->task,
        ];

        Log::info("Proccessing ...") ;
        //
        $request = Http::asMultipart();
        $request->attach('file_image',fopen($image->getRealPath(), 'r'), $image->getClientOriginalName()) ;
        $response = $request->post($this->baseUri, $data);

        //
        return $response->throw()->json();
    }
}
