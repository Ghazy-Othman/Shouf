<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class VendorResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     *
     * @return array<string, mixed>
     */
    public function toArray(Request $request): array
    {
        return [
            'id'            => $this->id,
            'shop_name'     => $this->shop_name,
            'address'       => $this->address,
            'description'   => $this->description,
            'phone_number'  => $this->phone_number,
            'website_url'   => $this->website_url,
            'social_links'  => $this->social_links,
            'rating'        => $this->rating,
            'logo_url'      => $this->getFirstMediaUrl('logo'),
        ];
    }
}
