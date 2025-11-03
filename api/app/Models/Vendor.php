<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Spatie\MediaLibrary\HasMedia;
use Spatie\MediaLibrary\InteractsWithMedia;

class Vendor extends Model implements HasMedia
{
    //
    use HasFactory, InteractsWithMedia;

    //
    protected $fillable = [
        'user_id',
        'shop_name',
        'address',
        'description',
        'phone_number',
        'website_url',
        'logo',
        'business_hours',
        'social_links',
        'rating',
    ];

    protected $casts = [
        'business_hours' => 'array',
        'social_links' => 'array',
        'is_verified' => 'boolean',
        'rating' => 'float',
    ];

    //
    public function user()
    {
        return $this->belongsTo(User::class);
    }

    //
    public function ads()
    {
        return $this->hasMany(Ad::class);
    }

    //
    public function tags()
    {
        return $this->belongsToMany(Tag::class, 'vendor_tag');
    }
}
