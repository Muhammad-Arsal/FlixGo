@extends('layouts.master_auth')
@section('content')	
<div class="sign section--bg" data-bg="{{asset('frontend/img/section/section.jpg')}}">
    <div class="container">
        <div class="row">
            <div class="col-12">
                <div class="sign__content">
                    <!-- registration form -->

                    <form action="{{route('user.registerStore')}}" class="sign__form" method="POST">
                        @csrf
                        <a href="{{route('user.home')}}" class="sign__logo">
                            <img src="{{asset('frontend/img/logo.svg')}}" alt="">
                        </a>

                        <div class="sign__group">
                            <input type="text" class="sign__input" name="name" placeholder="Name">
                        </div>
                        
                        <div class="sign__group">
                            <input type="text" class="sign__input" name="email" placeholder="Email">
                        </div>
                        
                        <div class="sign__group">
                            <input type="password" class="sign__input" name="password" placeholder="Password">
                        </div>
                        
                        <div class="sign__group">
                            <input type="password" class="sign__input" name="password_confirmation" placeholder="Confirm Password">
                        </div>
                        
                        <button class="sign__btn" type="submit">Sign up</button>
                        
                        <span class="sign__text">Already have an account? <a href="signin.html">Sign in!</a></span>
                    </form>

                    <!-- registration form -->
                </div>
            </div>
        </div>
    </div>
</div>
@endsection