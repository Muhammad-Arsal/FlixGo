@extends('layouts.master')
@section('content')
	<!-- page title -->
	<section class="section section--first section--bg" data-bg="{{ asset('frontend/img/section/section.jpg') }}">
		<div class="container">
			<div class="row">
				<div class="col-12">
					<div class="section__wrap">
						<!-- section title -->
						<h2 class="section__title">Catalog grid</h2>
						<!-- end section title -->

						<!-- breadcrumb -->
						<ul class="breadcrumb">
							<li class="breadcrumb__item"><a href="{{route('user.home')}}">Home</a></li>
							<li class="breadcrumb__item breadcrumb__item--active">Catalog grid</li>
						</ul>
						<!-- end breadcrumb -->
					</div>
				</div>
			</div>
		</div>
	</section>
	<!-- end page title -->

	<form method="GET" action="{{ route('movies.filter') }}">
		<!-- filter -->
		<div class="filter">
			<div class="container">
				<div class="row">
					<div class="col-12">
						<div class="filter__content">
							<div class="filter__items">
								<!-- Genre filter -->
								<div class="filter__item" id="filter__genre">
									<span class="filter__item-label">GENRE:</span>
									<div class="filter__item-btn dropdown-toggle" role="navigation" id="filter-genre" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
										<input type="text" name="genre" id="genreInput" value="{{ $genre ?? 'Select Genre' }}" readonly>
										<span></span>
									</div>
									<ul class="filter__item-menu dropdown-menu scrollbar-dropdown" aria-labelledby="filter-genre">
										<li data-value="Action">Action</li>
										<li data-value="Adventure">Adventure</li>
										<li data-value="Animation">Animation</li>
										<li data-value="Biography">Biography</li>
										<li data-value="Comedy">Comedy</li>
										<li data-value="Crime">Crime</li>
										<li data-value="Documentary">Documentary</li>
										<li data-value="Drama">Drama</li>
										<li data-value="Family">Family</li>
										<li data-value="Fantasy">Fantasy</li>
										<li data-value="History">History</li>
										<li data-value="Horror">Horror</li>
										<li data-value="Music">Music</li>
										<li data-value="Musical">Musical</li>
										<li data-value="Mystery">Mystery</li>
										<li data-value="Romance">Romance</li>
										<li data-value="Sci-Fi">Science Fiction</li>
										<li data-value="Sport">Sport</li>
										<li data-value="Thriller">Thriller</li>
										<li data-value="War">War</li>
										<li data-value="Western">Western</li>
									</ul>
									
								</div>
	
								<!-- IMBd filter -->
								<div class="filter__item" id="filter__rate">
									<span class="filter__item-label">IMBd:</span>
									<div class="filter__item-btn dropdown-toggle" role="button" id="filter-rate" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
										<div class="filter__range">
											<div id="filter__imbd-start"></div>
											<div id="filter__imbd-end"></div>
										</div>
										<span></span>
									</div>
									<div class="filter__item-menu filter__item-menu--range dropdown-menu" aria-labelledby="filter-rate">
										<div id="filter__imbd"></div>
									</div>
								</div>
								<input type="hidden" name="imdb_min" id="imdbMinInput">
								<input type="hidden" name="imdb_max" id="imdbMaxInput">
	
								<!-- Year filter -->
								<div class="filter__item" id="filter__year">
									<span class="filter__item-label">RELEASE YEAR:</span>
									<div class="filter__item-btn dropdown-toggle" role="button" id="filter-year" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
										<div class="filter__range">
											<div id="filter__years-start"></div>
											<div id="filter__years-end"></div>
										</div>
										<span></span>
									</div>
									<div class="filter__item-menu filter__item-menu--range dropdown-menu" aria-labelledby="filter-year">
										<div id="filter__years"></div>
									</div>
								</div>
								<input type="hidden" name="year_min" id="yearMinInput">
								<input type="hidden" name="year_max" id="yearMaxInput">
							</div>
	
							<!-- Submit button -->
							<button class="filter__btn" type="submit">apply filter</button>
						</div>
					</div>
				</div>
			</div>
		</div>
	</form>	

	<!-- catalog -->
	<div class="catalog">
		<div class="container">
			<div class="row">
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

	<!-- expected premiere -->
	<section class="section section--bg" data-bg="img/section/section.jpg">
		<div class="container">
			<div class="row">
				<!-- section title -->
				<div class="col-12">
					<h2 class="section__title">Recommended For You</h2>
				</div>
				<!-- end section title -->

				@foreach ($recommended_for_you as $item)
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

				<!-- section btn -->
				<div class="col-12">
					<a href="#" class="section__btn">Show more</a>
				</div>
				<!-- end section btn -->
			</div>
		</div>
	</section>
	<!-- end expected premiere -->
@endsection