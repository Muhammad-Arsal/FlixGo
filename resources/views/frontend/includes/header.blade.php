<!-- header -->
<header class="header">
    <div class="header__wrap">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <div class="header__content">
                        <!-- header logo -->
                        <a href="{{ route('user.home') }}" class="header__logo">
                            <img src="{{ asset('frontend/img/logo.svg') }}" alt="Logo">
                        </a>                        
                        <!-- end header logo -->

                        <!-- header nav -->
                        <ul class="header__nav">
                            {{-- <!-- dropdown -->
                            <li class="header__nav-item">
                                <a class="dropdown-toggle header__nav-link" href="#" role="button" id="dropdownMenuHome" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Home</a>

                                <ul class="dropdown-menu header__dropdown-menu" aria-labelledby="dropdownMenuHome">
                                    <li><a href="index.html">Home slideshow bg</a></li>
                                    <li><a href="index2.html">Home static bg</a></li>
                                </ul>
                            </li>
                            <!-- end dropdown --> --}}

                            <li class="header__nav-item">
                                <a href="{{route('user.home')}}" class="header__nav-link">Home</a>
                            </li>
                            
                            <li class="header__nav-item">
                                <a href="{{route('catalog')}}" class="header__nav-link">Catalog</a>
                            </li>
                            

                            <li class="header__nav-item">
                                <a href="{{route('faceapi.index')}}" class="header__nav-link">Emotion based Selection</a>
                            </li>

                            <li class="header__nav-item">
                                <a href="{{route('user.faq')}}" class="header__nav-link">FAQ</a>
                            </li>

                            <!-- end dropdown -->
                        </ul>
                        <!-- end header nav -->

                        <!-- header auth -->
                        <div class="header__auth">

                            @if(Auth::guard('consumer')->check())
                                <button class="header__search-btn" type="button" style="margin-right: 20px;">
                                    <i class="icon ion-ios-search"></i>
                                </button>

                                <li class="dropdown header__nav-item">
                                    @php
                                        $user = Auth::guard('consumer')->user();
                                        $profileImage = $user && $user->profile_image ? asset('storage/profile_images/' . $user->profile_image) : asset('img/review.jpg');
                                    @endphp
                                
                                    @if($user)
                                        <a class="dropdown-toggle header__nav-link header__nav-link--more" href="#" role="button" id="dropdownMenuConsumer" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                            <img src="{{ $profileImage }}" alt="Profile" class="rounded-circle" style="width: 35px; height: 35px; object-fit: cover; border-radius: 50%;">
                                        </a>
                                
                                        <ul class="dropdown-menu header__dropdown-menu" aria-labelledby="dropdownMenuConsumer">
                                            <li class="dropdown-item" style="color: white;"><a href="">{{ $user->name }}</a>
                                            </li>
                                            <li class="dropdown-item" style="color: white;"><a href="{{ route('profile.page') }}">Profile</a></li>
                                            <li class="dropdown-item" style="color: white;"><a href="{{ route('watchlist.page') }}">Watchlist</a></li>
                                            <li><a class="dropdown-item" href="{{ route('user.logout') }}">Logout</a></li>
                                        </ul>
                                    @else
                                        <a class="header__nav-link" href="{{ route('login') }}">Sign In</a>
                                    @endif
                                </li>
                                                               
                            @else
                                <button class="header__search-btn" type="button">
                                    <i class="icon ion-ios-search"></i>
                                </button>
                                <a href="{{ route('user.login') }}" class="header__sign-in">
                                    <i class="icon ion-ios-log-in"></i>
                                    <span>Sign In</span>
                                </a>
                            @endif

                        </div>
                        <!-- end header auth -->

                        <!-- header menu btn -->
                        <button class="header__btn" type="button">
                            <span></span>
                            <span></span>
                            <span></span>
                        </button>
                        <!-- end header menu btn -->
                    </div>
                </div>
            </div>
        </div>
    </div>

<!-- header search -->
<form action="{{ route('movies.search') }}" method="GET" class="header__search">
	<div class="container">
		<div class="row">
			<div class="col-12">
				<div class="header__search-content">
					<input type="text" name="query" placeholder="Search for a movie, that you are looking for" value="{{ request('query') }}">
					<button type="submit">search</button>
				</div>
			</div>
		</div>
	</div>
</form>
<!-- end header search -->

</header>
<!-- end header -->