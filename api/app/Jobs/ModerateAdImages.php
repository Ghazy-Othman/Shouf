<?php

namespace App\Jobs;

use App\Events\ImageModerationCompleted;
use App\Helpers\ModerationNotificationHelper;
use App\Models\Ad;
use App\Models\AdNotification;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Foundation\Queue\Queueable;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Log;
use App\Services\ImageModerationService;


class ModerateAdImages implements ShouldQueue
{
    use Queueable, Dispatchable, SerializesModels;

    //
    protected Ad $ad;


    //
    public function __construct(Ad $ad)
    {
        $this->ad = $ad;
    }

    //
    public function handle(ImageModerationService $moderator): void
    {
        //
        $result = [];
        Log::info("Start Image Moderation... ⏳");
        //
        foreach ($this->ad->getMedia('images') as $media) {
            $filePath = $media->getPath();
            $file = new \Illuminate\Http\UploadedFile(
                $filePath,
                basename($filePath),
                $media->mime_type,
                null,
                true
            );
            $result[$media->id] = $moderator->moderate($file);
        }

        Log::info("Finish Image Moderation...🔁");

        //
        $imagePayload = ModerationNotificationHelper::buildNotificationPayload($this->ad, $result);

        Log::info("Check image moderation status 🔁");
        if ($imagePayload['status'] === 'Rejected') {

            Log::info("Images rejected. Send notification...🔔");
            //
            AdNotification::create([
                'user_id' => $this->ad->vendor->user_id,
                'ad_id'   => $this->ad->id,
                'content' => $imagePayload['content'],
                'status'  => $imagePayload['status'],
                'message' => $imagePayload['message'],
            ]);

            $this->ad->update(['status' => 'rejected']);
            return;
        }

        Log::info("Images passed ✅");

        //
        ModerateAdText::dispatch($this->ad, $imagePayload);
    }
}
