<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class AdNotification extends Model
{
    //
    protected $fillable = [
        'user_id',
        'ad_id',
        'content',
        'message',
        'status'
    ];

    //
    public function ad(): BelongsTo
    {
        return $this->belongsTo(Ad::class);
    }

    //
    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }
}
