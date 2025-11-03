<?php

namespace App\Listeners;

use App\Events\ImageModerationCompleted;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Queue\InteractsWithQueue;

class SendImageModerationResultNotification
{
    /**
     * Create the event listener.
     */
    public function __construct()
    {
        //
    }

    //
    public function handle(ImageModerationCompleted $event): void
    {
        ///TODO : Notify user 
    }
}
