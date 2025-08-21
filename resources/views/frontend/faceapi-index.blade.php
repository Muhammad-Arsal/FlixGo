@extends('layouts.master')
@push('css')
<style>
    #video, #overlay {
    max-width: 100%;
    height: auto;
    }
    #loader {
    transition: opacity 0.5s ease;
    margin: 2em 0;
    }
    #loader.hidden {
    opacity: 0;
    pointer-events: none;
    }
    .custom-spinner {
    border: 6px solid #f3f3f3;
    border-top: 6px solid #007bff;
    border-radius: 50%;
    width: 48px;
    height: 48px;
    animation: spin 1s linear infinite;
    margin: 0 auto;
    }
    @keyframes spin {
    0% { transform: rotate(0deg); }
    100% { transform: rotate(360deg); }
    }
    </style>
@endpush
@section('content')
<div class="container text-center mt-5">
    <h2>Detecting Your Mood...</h2>
    <div id="mood-modal" style="text-align: center;">
        <div style="position: relative; display: inline-block; text-align: center;">
            <video id="video" width="100%" height="560" autoplay muted playsinline></video>
            <canvas id="overlay" style="position: absolute; top: 0; left: 0;"></canvas>
            </div>
        <p style="margin: 2em 0; color: white; text-align: center;">Mood: <span id="emotion">Detecting...</span></p>
        <div id="movie-list" class="mt-4"></div>
    </div>
    <div id="loader" style="display: block;" class="text-center mt-5">
        <div class="custom-spinner"></div>
        </div>
 
</div>
<script src="{{ asset('js/face-api.min.js') }}"></script>
<script>
   const moodGenreMap = {
        happy: 'Comedy',            // Lighthearted, humorous, uplifting
        sad: 'Drama',              // Emotional depth, character-driven
        angry: 'Action',           // High energy, conflict, intensity
        surprised: 'Mystery',      // Unexpected twists, suspenseful revelations
        neutral: 'Animation',    // Balanced, informative, observational
        fearful: 'Thriller',       // Tension, psychological intensity
        disgusted: 'Horror'        // Disturbing themes, grotesque visuals
    };

    async function loadModels() 
    {
        const MODEL_URL = '/models';
        await faceapi.nets.tinyFaceDetector.loadFromUri(MODEL_URL);
        await faceapi.nets.faceExpressionNet.loadFromUri(MODEL_URL);
        await faceapi.nets.faceLandmark68Net.loadFromUri(MODEL_URL);
        console.log('Models loaded');
    }
    async function startVideo() 
    {
        try {
            const stream = await navigator.mediaDevices.getUserMedia({ video: true });
            const video = document.getElementById('video');
            video.srcObject = stream;
        } catch (err) {
            alert('Camera access is required to detect your mood.');
            console.error(err);
        }
    }
    function getDominantExpression(expressions) 
    {
        return Object.entries(expressions).reduce((a, b) => a[1] > b[1] ? a : b)[0];
    }

    async function detectMood() 
    {
        const video = document.getElementById('video');
        const canvas = document.getElementById('overlay');
        const context = canvas.getContext('2d');

        const loader = document.getElementById('loader');
        loader.style.display = 'block'; 

        video.addEventListener('play', () => {
            const displaySize = {
                width: video.clientWidth,
                height: video.clientHeight
            };
            canvas.width = displaySize.width;
            canvas.height = displaySize.height;
            faceapi.matchDimensions(canvas, displaySize);
            const interval = setInterval(async () => {
                const detection = await faceapi
                    .detectSingleFace(video, new faceapi.TinyFaceDetectorOptions())
                    .withFaceLandmarks()
                    .withFaceExpressions();
                context.clearRect(0, 0, canvas.width, canvas.height);
                if (detection) {
                    const resized = faceapi.resizeResults(detection, displaySize);
                    faceapi.draw.drawDetections(canvas, resized);
                    faceapi.draw.drawFaceLandmarks(canvas, resized);
                    faceapi.draw.drawFaceExpressions(canvas, resized);
                    const mood = getDominantExpression(detection.expressions);
                    document.getElementById('emotion').innerText = mood;
                    loader.style.display = 'none';
                    clearInterval(interval);

                    fetchMovies(moodGenreMap[mood]);
                }
            }, 1000);
        });
    }

    function fetchMovies(genre) 
    {
        let baseRoute = @json(route('catalog', ['genre' => 'GENRE_PLACEHOLDER']));
        let route = baseRoute.replace('GENRE_PLACEHOLDER', genre);

        const interval = setInterval(async () => {
            window.location.href = route;
        }, 2000);
    }


    window.addEventListener('DOMContentLoaded', async () => {
        await loadModels();
        await startVideo();
        await detectMood();
    });
</script>
@endsection 