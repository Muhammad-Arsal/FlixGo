<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use App\Models\User;

class Reviews extends Model
{
    protected $table = "reviews";

    protected $fillable = ['user_id', 'movie_id', 'title', 'review', 'rating'];

    public function user()
    {
        return $this->belongsTo(Consumer::class);
    }
}
