<?php

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

class FaceApiController extends Controller
{
    public function index(){
        return view('frontend.faceapi-index');
    }
}
