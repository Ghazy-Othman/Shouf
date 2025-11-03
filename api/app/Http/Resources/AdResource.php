<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class AdResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     *
     * @return array<string, mixed>
     */
    public function toArray(Request $request): array
    {
        return [
            'id'       => $this->id,
            'title'    => $this->title,
            'content'  => $this->content,
            'status'   => $this->status,
            'views'    => $this->views_count,
            'created'  => $this->created_at,
            'images'   => $this->getMedia('images')->map(fn($media) => $media->getUrl()),
            'tags'     => $this->tags->pluck('name'),
            'vendor'   => [
                'id' => $this->vendor->id,
                'shop_name' => $this->vendor->shop_name,
            ]
        ];
    }
}
