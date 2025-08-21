@extends('layouts.master')
@section('content')
<!-- page title -->
<section class="section section--first section--bg" data-bg="{{ asset('frontend/img/section/section.jpg') }}">
	<div class="container">
		<div class="row">
			<div class="col-12">
				<div class="section__wrap">
					<!-- section title -->
					<h2 class="section__title">FAQ</h2>
					<!-- end section title -->

					<!-- breadcrumb -->
					<ul class="breadcrumb">
						<li class="breadcrumb__item"><a href="{{route('user.home')}}">Home</a></li>
						<li class="breadcrumb__item breadcrumb__item--active">FAQ</li>
					</ul>
					<!-- end breadcrumb -->
				</div>
			</div>
		</div>
	</div>
</section>
<!-- end page title -->

<!-- faq -->
<section class="section">
	<div class="container">
		<div class="row">
			<div class="col-12 col-md-6">
				<div class="faq">
					<h3 class="faq__title">How does the emotion-based recommendation system work?</h3>
					<p class="faq__text">Our system uses advanced algorithms to detect your current emotion through facial expressions or text inputs, and then recommends movies that match or enhance your mood.</p>
				</div>

				<div class="faq">
					<h3 class="faq__title">Is the emotion detection always accurate?</h3>
					<p class="faq__text">While we use state-of-the-art technology, emotion detection can vary depending on lighting, facial clarity, and expression intensity. We’re constantly improving accuracy to give better results.</p>
				</div>

				<div class="faq">
					<h3 class="faq__title">What emotions can the system detect?</h3>
					<p class="faq__text">Currently, we detect emotions such as happiness, sadness, anger, fear, surprise, and neutrality. Each emotion is matched to a genre or mood-based film list curated to suit you.</p>
				</div>

				<div class="faq">
					<h3 class="faq__title">Can I manually select an emotion?</h3>
					<p class="faq__text">Yes! If you prefer to skip emotion detection, you can choose your mood manually and we’ll recommend based on that.</p>
				</div>

				<div class="faq">
					<h3 class="faq__title">Why didn’t I get a movie that fits my mood?</h3>
					<p class="faq__text">Movie suggestions are based on the closest match to your detected or selected emotion. If the result doesn’t feel right, try refreshing or selecting the mood manually.</p>
				</div>
			</div>

			<div class="col-12 col-md-6">
				<div class="faq">
					<h3 class="faq__title">How is my facial data handled?</h3>
					<p class="faq__text">We take your privacy seriously. Your facial data is never stored — it’s used once during the session and discarded immediately after emotion detection.</p>
				</div>

				<div class="faq">
					<h3 class="faq__title">Do I need a webcam to use this?</h3>
					<p class="faq__text">Only if you want to use the facial emotion detection. Otherwise, you can use text mood input or select manually to get recommendations.</p>
				</div>

				<div class="faq">
					<h3 class="faq__title">What if I’m feeling multiple emotions?</h3>
					<p class="faq__text">Great question! The system detects the dominant emotion, but we’re working on multi-emotion support to give more personalized blends soon.</p>
				</div>
			</div>
		</div>
	</div>
</section>
<!-- end faq -->

@endsection