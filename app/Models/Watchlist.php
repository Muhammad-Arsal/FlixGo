<?php

namespace App\Models;
use App\Models\Movies;

use Illuminate\Database\Eloquent\Model;

class Watchlist extends Model
{
    protected $table = "watchlist";

    protected $fillable = ['user_id', 'movie_id'];
}
