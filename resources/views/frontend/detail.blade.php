@extends('layouts.master')
@section('content')	
    <!-- details -->
	<section class="section details">
		<!-- details background -->
		<div class="details__bg" data-bg="img/home/home__bg.jpg"></div>
		<!-- end details background -->

		<!-- details content -->
		<div class="container">
			<div class="row">
				<!-- title -->
				<div class="col-12">
					<h1 class="details__title">{{$movie->title}}</h1>
				</div>
				<!-- end title -->

				<!-- content -->
				<div class="col-12 col-xl-6">
					<div class="card card--details">
						<div class="row">
							<!-- card cover -->
							<div class="col-12 col-sm-4 col-md-4 col-lg-3 col-xl-5">
								<div class="card__cover">
									<img src="{{$movie->poster}}" alt="">
								</div>
							</div>
							<!-- end card cover -->

							<!-- card content -->
							<div class="col-12 col-sm-8 col-md-8 col-lg-9 col-xl-7">
								<div class="card__content">
									<div class="card__wrap">
										<span class="card__rate"><i class="icon ion-ios-star"></i>{{ number_format($movie->ratings, 1) }}</span>
										<ul class="card__list">
											<li>
												@php
													$currentUser = auth('consumer')->user();
													if($currentUser){
														$isInWatchlist = $currentUser->watchlist->contains($movie->id);
													}
													
												@endphp

												@if ($currentUser)
														@if (!$isInWatchlist)
														<form action="{{ route('watchlist.add',  $movie->id) }}" method="POST" style="display: inline;">
															@csrf
															<input type="hidden" name="movie_id" value="{{ $movie->id }}">
															<button type="submit" style="background: none; border: none; color: inherit; padding: 0; cursor: pointer;">
																Add to Watchlist
															</button>
														</form>
													@else
														<form action="{{ route('watchlist.remove', $movie->id) }}" method="POST" style="display: inline;">
															@csrf
															<button type="submit" style="background: none; border: none; color: gray; padding: 0; cursor: pointer;">
																Remove from Watchlist
															</button>
														</form>
													@endif
												@endif
											</li>											
										</ul>
										
									</div>

									<ul class="card__meta">
										<li><span>Genre:</span> @foreach(array_slice(explode(',', $movie->genre), 0, 2) as $genre)
                                            <a href="{{ route('catalog', ['genre' => trim($genre)]) }}">{{ trim($genre) }}</a>
                                        @endforeach</li>
										<li><span>Release year:</span> {{$movie->year}}</li>
										<li><span>Running time:</span> {{$movie->runtime}}</li>
										<li><span>Director:</span> {{$movie->director}}</li>
									</ul>

									<div class="card__description card__description--details">
										{{$movie->plot}}
									</div>
								</div>
							</div>
							<!-- end card content -->
						</div>
					</div>
				</div>
				<!-- end content -->

				<!-- player -->
				<div class="col-12 col-xl-6">
					<iframe width="100%" height="315"
						src="https://www.youtube.com/embed/{{ getYoutubeId($movie->trailer) }}"
						title="YouTube video player"
						frameborder="0"
						allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
						allowfullscreen>
					</iframe>
				</div>				
				<!-- end player -->

				<div class="col-12">
					<div class="details__wrap">
						<!-- availables -->
						<div class="details__devices">
							<span class="details__devices-title">Available on devices:</span>
							<ul class="details__devices-list">
								<li><i class="icon ion-logo-apple"></i><span>IOS</span></li>
								<li><i class="icon ion-logo-android"></i><span>Android</span></li>
								<li><i class="icon ion-logo-windows"></i><span>Windows</span></li>
								<li><i class="icon ion-md-tv"></i><span>Smart TV</span></li>
							</ul>
						</div>
						<!-- end availables -->
					</div>
				</div>
			</div>
		</div>
		<!-- end details content -->
	</section>
	<!-- end details -->

	<!-- content -->
	<section class="content">
		<div class="content__head">
			<div class="container">
				<div class="row">
					<div class="col-12">
						<!-- content title -->
						<h2 class="content__title">Discover</h2>
						<!-- end content title -->

						<!-- content tabs nav -->
						<ul class="nav nav-tabs content__tabs" id="content__tabs" role="tablist">
							<li class="nav-item">
								<a class="nav-link active" data-toggle="tab" href="#tab-2" role="tab" aria-controls="tab-2" aria-selected="true">Reviews</a>
							</li>
						</ul>
						<!-- end content tabs nav -->

						<!-- content mobile tabs nav -->
						<div class="content__mobile-tabs" id="content__mobile-tabs">
							<div class="content__mobile-tabs-btn dropdown-toggle" role="navigation" id="mobile-tabs" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
								<input type="button" value="Comments">
								<span></span>
							</div>

							<div class="content__mobile-tabs-menu dropdown-menu" aria-labelledby="mobile-tabs">
								<ul class="nav nav-tabs" role="tablist">
									<li class="nav-item"><a class="nav-link active" id="1-tab" data-toggle="tab" href="#tab-1" role="tab" aria-controls="tab-1" aria-selected="true">Comments</a></li>

									<li class="nav-item"><a class="nav-link" id="2-tab" data-toggle="tab" href="#tab-2" role="tab" aria-controls="tab-2" aria-selected="false">Reviews</a></li>

									<li class="nav-item"><a class="nav-link" id="3-tab" data-toggle="tab" href="#tab-3" role="tab" aria-controls="tab-3" aria-selected="false">Photos</a></li>
								</ul>
							</div>
						</div>
						<!-- end content mobile tabs nav -->
					</div>
				</div>
			</div>
		</div>

		<div class="container">
			<div class="row">
				<div class="col-12 col-lg-8 col-xl-8">
					<!-- content tabs -->
					<div class="tab-content" id="myTabContent">
						<div class="tab-pane fade show active" id="tab-2" role="tabpanel" aria-labelledby="2-tab">
							<div class="row">
								<!-- reviews -->
								<div class="col-12">
									<div class="reviews">
										<ul class="reviews__list">
											@foreach($reviews as $review)
												<li class="reviews__item">
													<div class="reviews__autor">
														<img class="reviews__avatar" src="{{ asset('img/review.jpg') }}" alt="">
														<span class="reviews__name">{{ $review->title }}</span>
														<span class="reviews__time">{{ $review->created_at->format('d.m.Y, H:i') }} by {{ $review->user->name ?? 'John Doe' }}</span>
														<span class="reviews__rating">
															<i class="icon ion-ios-star"></i>{{ $review->rating }}
														</span>
													</div>
													<p class="reviews__text">{{ $review->review }}</p>
												</li>
											@endforeach
										</ul>
							
										<!-- review form -->
										<form action="{{ route('reviews.store', $movie->id) }}" method="POST" class="form">
											@csrf
											<input type="hidden" name="movie_id" value="{{ $movie->id }}">
							
											<input type="text" class="form__input" name="title" placeholder="Title" required>
											<textarea class="form__textarea" name="review" placeholder="Review" required></textarea>
							
											<!-- Slider and rating value -->
											<div class="form__slider">
												<div class="form__slider-rating" id="slider__rating"></div>
												<div class="form__slider-value" id="form__slider-value">8.6</div>
												<input type="hidden" name="rating" id="hiddenRating" value="8.6">
											</div>
							
											<button type="submit" class="form__btn">Send</button>
										</form>
									</div>
								</div>
							</div>
							
						</div>
					</div>
					<!-- end content tabs -->
				</div>

				<!-- sidebar -->
				<div class="col-12 col-lg-4 col-xl-4">
					<div class="row">
						<!-- section title -->
						<div class="col-12">
							<h2 class="section__title section__title--sidebar">You may also like...</h2>
						</div>
						<!-- end section title -->
						@foreach ($recommended_for_you as $item)
							<!-- card -->
							<div class="col-6 col-sm-4 col-lg-6">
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
							<!-- end card -->
						@endforeach
						
					</div>
				</div>
				<!-- end sidebar -->
			</div>
		</div>
	</section>
	<!-- end content -->
@endsection