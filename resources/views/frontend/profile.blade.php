@extends('layouts.master')
@push('css')
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/choices.js/public/assets/styles/choices.min.css" />
@endpush
@section('content')	
    <!-- page title -->
    <section class="section section--first section--bg" data-bg="{{ asset('frontend/img/section/section.jpg') }}">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <div class="section__wrap">
                        <!-- section title -->
                        <h2 class="section__title">Profile</h2>
                        <!-- end section title -->

                        <!-- breadcrumb -->
                        <ul class="breadcrumb">
                            <li class="breadcrumb__item"><a href="{{route('user.home')}}">Home</a></li>
                            <li class="breadcrumb__item breadcrumb__item--active">Profile</li>
                        </ul>
                        <!-- end breadcrumb -->
                    </div>
                </div>
            </div>
        </div> 
    </section>
    <!-- end page title -->

	<!-- content -->
	<section class="content">

		<div class="container">
            <div class="col-12" style="margin-top: 60px;">
                <div class="reviews">
                    <!-- review form -->
                    <form action="{{ route('profile.store', $currentUser->id) }}" method="POST" class="form" enctype="multipart/form-data">
                        @csrf
        
                        <label for="name" style="color: white; margin-top:5px;">Username</label>
                        <div>
                            <input value="{{ $currentUser->name }}" type="text" name="name" placeholder="Name" style="flex: 1; padding: 8px 12px; border: 1px solid #ccc; border-radius: 4px; width:100%;"  required>
                        </div>
                        <label for="file_name_display" style="color: white; margin-top:5px;">Profile Image</label>
                        <div style="display: flex; align-items: center; gap: 10px; width: 100%;">
                            <input
                                type="text"
                                id="filenameInput"
                                placeholder="Upload Profile Image"
                                readonly
                                name="file_name_display"
                                style="flex: 1; padding: 8px 12px; border: 1px solid #ccc; border-radius: 4px;"
                            >
                        
                            <button
                                type="button"
                                onclick="document.getElementById('hiddenFileInput').click();"
                                style="padding: 8px 16px; border: none; background-color: #de5063; color: white; border-radius: 4px; cursor: pointer;"
                            >
                                Choose File
                            </button>
                        
                            <input type="file" id="hiddenFileInput" name="profile_image" style="display: none;">
                        </div>
                        
                        
                        <label for="genresSelect" style="color: white; margin-top:5px;">Genres You Like</label>
                        <select id="genresSelect" name="genres[]" multiple>
                            @php
                                $availableGenres = [
                                    'Action', 'Drama', 'Comedy', 'Thriller',
                                    'Horror', 'Science Fiction', 'Animation', 'Mystery'
                                ];
                                $selectedGenres = $currentUser->liked_genre ?? [];
                            @endphp

                            @foreach($availableGenres as $genre)
                                <option value="{{ $genre }}" {{ in_array($genre, $selectedGenres) ? 'selected' : '' }}>
                                    {{ $genre }}
                                </option>
                            @endforeach
                        </select>


        
                        <button type="submit" class="form__btn">Submit</button>
                    </form>
                </div>
            </div>
		</div>
	</section>
	<!-- end content -->
@endsection

@push('js')
    <script src="https://cdn.jsdelivr.net/npm/choices.js/public/assets/scripts/choices.min.js"></script>
    <script>
        document.getElementById('hiddenFileInput').addEventListener('change', function () {
            const fileName = this.files[0]?.name || '';
            document.getElementById('filenameInput').value = fileName;
        });
    </script>
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            new Choices('#genresSelect', {
                removeItemButton: true,
                placeholderValue: 'Select genres you like',
            });
        });
    </script>

@endpush