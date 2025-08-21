<?php
namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use App\Notifications\ConsumerResetPasswordNotification;

class Consumer extends Authenticatable
{
    use Notifiable;

    protected $table = "consumer";

    protected $fillable = ['name', 'password', 'email', 'email_verified_at', 'status', 'profile_image', 'liked_genre'];

    protected $hidden = ['password', 'remember_token'];

    public function sendPasswordResetNotification($token): void
    {
        $this->notify(new ConsumerResetPasswordNotification($token));
    }

    protected $casts = [
        'liked_genre' => 'array',
    ];

    public function watchlist()
    {
        return $this->belongsToMany(Movies::class, 'watchlist')->withTimestamps();
    }

    
}

?>