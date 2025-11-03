<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Spatie\MediaLibrary\HasMedia;
use Spatie\MediaLibrary\InteractsWithMedia;

class Ad extends Model implements HasMedia
{
    //
    use HasFactory , InteractsWithMedia;

    //
    protected $fillable = [
        'vendor_id',
        'title',
        'content',
        'images',
        'status',
        'views_count',
    ];

    protected $casts = [
        'images' => 'array',
        'views_count' => 'integer',
    ];

    //
    public function vendor()
    {
        return $this->belongsTo(Vendor::class);
    }

    public function tags()
    {
        return $this->belongsToMany(Tag::class, 'ad_tag');
    }
}
