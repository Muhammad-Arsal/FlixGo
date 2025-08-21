<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Consumer;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Password;
use Illuminate\Support\Facades\Validator;
use Illuminate\Auth\Events\Registered;

class ConsumerAuthController extends Controller
{
    public function index()
    {
        return view('frontend.auth.singin');
    }

    public function register()
    {
        return view('frontend.auth.signup');
    }

    public function registerStore(Request $request)
    {        
        $request->validate([
            'name' => 'required|string|max:125',
            'email' => 'required|email|max:125|unique:consumer,email',
            'password' => 'required|min:6|confirmed',
        ]);

        $consumer = Consumer::create([
            'name' => $request->name,
            'email' => $request->email,
            'password' => Hash::make($request->password),
            'email_verified_at' => now(),
            'status' => 1,
        ]);

        Auth::guard('consumer')->login($consumer);

        return redirect()->route('user.home');
    }

    public function login(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
            'password' => 'required',
        ]);

        if (Auth::guard('consumer')->attempt(['email' => $request->email, 'password' => $request->password, 'status' => 1], $request->remember)) {
            $request->session()->regenerate();
            return redirect()->route('user.home');
        }

        return back()->withErrors(['email' => 'Invalid credentials or account inactive.'])->onlyInput('email');
    }

    public function logout(Request $request)
    {
        Auth::guard('consumer')->logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();
        return redirect()->route('user.home');
    }
    
}
