<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Spatie\Permission\Traits\HasRoles;
use Tymon\JWTAuth\Contracts\JWTSubject;

class User extends Authenticatable implements JWTSubject
{
    //
    use HasFactory, Notifiable, HasRoles;

    //
    protected $fillable = [
        'name',
        'email',
        'password',
        'profile_picture',
        'is_vendor',
    ];

    protected $hidden = ['password'];

    //
    protected $casts = [
        'is_vendor' => 'boolean',
    ];

    //
    //
    public function getJWTIdentifier()
    {
        return $this->getKey();
    }

    //
    public function getJWTCustomClaims()
    {
        return [
            'iss' => 'shouf',
            'email' => $this->email,
            'role' => $this->getRole(),
            'permissions' => $this->getPermissions(),
        ];
    }

    //
    public function getRole()
    {
        return $this->roles->pluck('name')->first();
    }

    //
    public function getPermissions()
    {
        return $this->getAllPermissions()->pluck('name')->toArray();
    }

    //
    public function vendor()
    {
        return $this->hasOne(Vendor::class);
    }
}
