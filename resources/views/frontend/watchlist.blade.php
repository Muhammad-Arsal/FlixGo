@extends('layouts.master')
@section('content')
	<!-- page title -->
	<section class="section section--first section--bg" data-bg="{{ asset('frontend/img/section/section.jpg') }}">
		<div class="container">
			<div class="row">
				<div class="col-12">
					<div class="section__wrap">
						<!-- section title -->
						<h2 class="section__title">Watchlist</h2>
						<!-- end section title -->

						<!-- breadcrumb -->
						<ul class="breadcrumb">
							<li class="breadcrumb__item"><a href="{{route('user.home')}}">Home</a></li>
							<li class="breadcrumb__item breadcrumb__item--active">Watchlist</li>
						</ul>
						<!-- end breadcrumb -->
					</div>
				</div>
			</div>
		</div>
	</section>
	<!-- end page title -->

	<!-- catalog -->
	<div class="catalog">
		<div class="container">
			<div class="row" style="margin-top: 40px;">
				<!-- card -->
				@foreach ($all_movies as $item)
				<div class="col-6 col-sm-4 col-lg-3 col-xl-2">
                    
                    <div class="card">
                        <div class="card__cover">
                            <img src="{{ $item->poster }}" alt="">
                            <a href="{{route('detail',$item->id)}}" class="card__play">
                                <i class="icon ion-ios-play"></i>
                            </a>
                        </div>
                        <div class="card__content">
                            <h3 class="card__title"><a href="{{route('detail',$item->id)}}">{{$item->title}}</a></h3>
                            <span class="card__category">
								@foreach(array_slice(explode(',', $item->genre), 0, 2) as $genre)
									<a href="{{ route('catalog', ['genre' => trim($genre)]) }}">{{ trim($genre) }}</a>
								@endforeach
							</span>							
                            <span class="card__rate"><i class="icon ion-ios-star"></i>{{ number_format($item->ratings, 1) }}</span>
                        </div>
                    </div>
                
                </div>
				@endforeach
				<!-- end card -->
				  
				<!-- paginator -->

				<!-- Paginator -->
				<div class="col-12">
					@if ($all_movies->lastPage() > 1)
						<ul class="paginator">
							<!-- Previous Page Link -->
							<li class="paginator__item paginator__item--prev {{ $all_movies->onFirstPage() ? 'disabled' : '' }}">
								<a href="{{ $all_movies->appends(request()->query())->previousPageUrl() }}">
									<i class="icon ion-ios-arrow-back"></i>
								</a>
							</li>

							<!-- Pagination Elements -->
							@foreach(range(1, $all_movies->lastPage()) as $page)
								<li class="paginator__item {{ $all_movies->currentPage() == $page ? 'paginator__item--active' : '' }}">
									<a href="{{ $all_movies->appends(request()->query())->url($page) }}">{{ $page }}</a>
								</li>
							@endforeach

							<!-- Next Page Link -->
							<li class="paginator__item paginator__item--next {{ $all_movies->currentPage() == $all_movies->lastPage() ? 'disabled' : '' }}">
								<a href="{{ $all_movies->appends(request()->query())->nextPageUrl() }}">
									<i class="icon ion-ios-arrow-forward"></i>
								</a>
							</li>
						</ul>
					@endif
				</div>
				<!-- end paginator -->
			</div>
		</div>
	</div>
	<!-- end catalog -->
@endsection