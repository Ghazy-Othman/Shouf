<?php

namespace App\Models;

use App\Observers\TagObserver;
use Illuminate\Database\Eloquent\Attributes\ObservedBy;
use Illuminate\Database\Eloquent\Casts\Attribute;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

#[ObservedBy(TagObserver::class)]
class Tag extends Model
{
    //
    use HasFactory;

    //
    protected $fillable = [
        'name',
        'slug',
    ];

    // 
    public function name(): Attribute
    {
        return Attribute::make(
            set: fn($value) => strtolower($value)
        );
    }

    //
    public function ads()
    {
        return $this->belongsToMany(Ad::class, 'ad_tag');
    }

    //
    public function vendors()
    {
        return $this->belongsToMany(Vendor::class, 'vendor_tag');
    }
}
