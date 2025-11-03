<?php

namespace App\Events;

use App\Models\Ad;
use Illuminate\Broadcasting\Channel;
use Illuminate\Broadcasting\InteractsWithSockets;
use Illuminate\Broadcasting\PresenceChannel;
use Illuminate\Broadcasting\PrivateChannel;
use Illuminate\Contracts\Broadcasting\ShouldBroadcast;
use Illuminate\Foundation\Events\Dispatchable;
use Illuminate\Queue\SerializesModels;

class ImageModerationCompleted
{
    use Dispatchable, InteractsWithSockets, SerializesModels;

    public Ad $ad;
    public array $result;


    //
    public function __construct(Ad $ad, array $result)
    {
        $this->ad = $ad;
        $this->result = $result;
    }

    //
    public function broadcastOn(): array
    {
        return [
            new PrivateChannel('channel-name'),
        ];
    }
}
