@extends('layouts.master_auth')
@section('content')	
<div class="sign section--bg" data-bg="{{ asset('frontend/img/section/section.jpg') }}">
    <div class="container">
        <div class="row">
            <div class="col-12">
                <div class="sign__content">
                    <form action="{{route('user.login.post')}}" method="POST" class="sign__form">
                        @csrf
                        <a href="{{ route('user.home') }}" class="sign__logo">
                            <img src="{{ asset('frontend/img/logo.svg') }}" alt="">
                        </a>

                        <div class="sign__group">
                            <input type="text" name="email" class="sign__input" placeholder="Email" value="{{ old('email') }}">
                        </div>

                        <div class="sign__group">
                            <input type="password" name="password" class="sign__input" placeholder="Password">
                        </div>

                        <div class="sign__group sign__group--checkbox">
                            <input id="remember" name="remember" type="checkbox" {{ old('remember') ? 'checked' : '' }}>
                            <label for="remember">Remember Me</label>
                        </div>
                        
                        <button class="sign__btn" type="submit">Sign in</button>

                        <span class="sign__text">Don't have an account? <a href="{{ route('user.register') }}">Sign up!</a></span>

                        <span class="sign__text"><a href="{{route('user.password.request')}}">Forgot password?</a></span>
                    </form>
                    <!-- end authorization form -->
                </div>
            </div>
        </div>
    </div>
</div>

@endsection