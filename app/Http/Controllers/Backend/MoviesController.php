<?php

namespace App\Http\Controllers\backend;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Str;
use App\Models\Movies;
use Carbon\Carbon;



class MoviesController extends Controller
{
    public $module_title;

    public $module_name;

    public $module_path;

    public $module_icon;

    public $module_model;

    public function __construct()
    {
        // Page Title
        $this->module_title = 'Movies';

        // module name
        $this->module_name = 'movies';

        // directory path of the module
        $this->module_path = 'movies';

        // module icon
        $this->module_icon = 'fa-solid fa-video';

        // module model name, path
        $this->module_model = "App\Models\Movies";
    }

    public function index()
    {
        $module_title = $this->module_title;
        $module_name = $this->module_name;
        $module_path = $this->module_path;
        $module_icon = $this->module_icon;
        $module_model = $this->module_model;
        $module_name_singular = Str::singular($module_name);

        $module_action = 'List';

        $allMovies = Movies::orderBy('created_at', 'desc')->paginate(10);

        return  view("backend.movies.movies",  compact('allMovies', 'module_title', 'module_name', 'module_path', 'module_icon', 'module_action', 'module_name_singular'));
    }

    public function add(){
        $module_title = $this->module_title;
        $module_name = $this->module_name;
        $module_path = $this->module_path;
        $module_icon = $this->module_icon;
        $module_model = $this->module_model;
        $module_name_singular = Str::singular($module_name);

        $module_action = 'Add';

        return view("backend.movies.add", compact('module_title', 'module_name', 'module_path', 'module_icon', 'module_action', 'module_name_singular'));
    }


    public function store(Request $request)
    {
        $request->validate([
            'movie_name' => 'required|string',
        ]);

        $movieName = $request->input('movie_name');
        $apiKey = env('TMDB_API_KEY');

        $response = Http::get("https://api.themoviedb.org/3/search/movie", [
            'query' => $movieName,
            'api_key' => $apiKey,
            'language' => 'en-US',
            'include_adult' => false,
        ]);

        if ($response->successful() && !empty($response->json('results'))) {
            $movieData = $response->json('results')[0]; 
            $movieId = $movieData['id'];

            $existingMovie = Movies::where('imdb_id', $movieData['id'])->first();
            if ($existingMovie) {
                return redirect()->route('backend.movies.index')->with('error', 'This movie already exists in the database.');
            }

            $detailsResponse = Http::get("https://api.themoviedb.org/3/movie/{$movieId}", [
                'api_key' => $apiKey,
                'language' => 'en-US',
            ]);

            $creditsResponse = Http::get("https://api.themoviedb.org/3/movie/{$movieId}/credits", [
                'api_key' => $apiKey,
            ]);

            $videosResponse = Http::get("https://api.themoviedb.org/3/movie/{$movieId}/videos", [
                'api_key' => $apiKey,
            ]);

            if ($detailsResponse->successful()) {
                $movieDetails = $detailsResponse->json();
                $credits = $creditsResponse->successful() ? $creditsResponse->json() : [];

                $directors = collect($credits['crew'])->where('job', 'Director')->pluck('name')->implode(', ');
                $writers = collect($credits['crew'])->where('job', 'Writer')->pluck('name')->implode(', ');
                $actors = collect($credits['cast'])->take(5)->pluck('name')->implode(', ');

                $releasedDate = isset($movieDetails['release_date']) ? Carbon::parse($movieDetails['release_date'])->format('Y-m-d') : null;

                $videos = $videosResponse->successful() ? $videosResponse->json('results') : [];
                $trailer = null;
                foreach ($videos as $video) {
                    if ($video['type'] === 'Trailer' && $video['site'] === 'YouTube') {
                        $trailer = "https://www.youtube.com/watch?v=" . $video['key'];
                        break;
                    }
                }

                $genres = array_column($movieDetails['genres'], 'name');
                $genreList = implode(', ', $genres);
                $prominentGenre = $genres[0] ?? null;


                $movie = [
                    'title' => $movieDetails['title'],
                    'year' => isset($movieDetails['release_date']) ? substr($movieDetails['release_date'], 0, 4) : null,
                    'rated' => 'N/A',
                    'released' => $releasedDate,
                    'runtime' => $movieDetails['runtime'] ? $movieDetails['runtime'] . ' min' : null,
                    'genre' => $genreList,
                    'prominent_genre' => $prominentGenre,
                    'director' => $directors,
                    'writer' => $writers,
                    'actors' => $actors,
                    'plot' => $movieDetails['overview'],
                    'language' => implode(', ', $movieDetails['spoken_languages'] ? array_column($movieDetails['spoken_languages'], 'name') : []),
                    'country' => 'N/A',
                    'awards' => 'N/A',
                    'poster' => "https://image.tmdb.org/t/p/w500" . $movieDetails['poster_path'],
                    'ratings' => $movieDetails['vote_average'],
                    'metascore' => 'N/A',
                    'imdb_rating' => $movieDetails['vote_average'],
                    'imdb_votes' => $movieDetails['vote_count'],
                    'imdb_id' => $movieDetails['id'],
                    'type' => 'movie',
                    'dvd' => 'N/A',
                    'box_office' => 'N/A',
                    'production' => isset($movieDetails['production_companies'][0]['name']) ? $movieDetails['production_companies'][0]['name'] : 'N/A',
                    'website' => $movieDetails['homepage'] ?? 'N/A',
                    'trailer' => $trailer,
                ];

                Movies::create($movie);

                return redirect()->route('backend.movies.index')->with('success', 'Movie data successfully added to the database.');
            }
        }

        return redirect()->route('backend.movies.add')->with('error', 'Movie not found or an error occurred. Please try again.');
    }



    public function edit(Request $request){
        $module_title = $this->module_title;
        $module_name = $this->module_name;
        $module_path = $this->module_path;
        $module_icon = $this->module_icon;
        $module_model = $this->module_model;
        $module_name_singular = Str::singular($module_name);

        $module_action = 'Edit';

        $movie = Movies::where('id',$request->id)->first();

        return  view("backend.movies.edit",  compact('movie', 'module_title', 'module_name', 'module_path', 'module_icon', 'module_action', 'module_name_singular'));
    }

    public function update(Request $request, $id){
        $validatedData = $request->validate([
            'title' => 'required|string|max:255',
            'year' => 'required',
            'rated' => 'nullable|string|max:255',
            'released' => 'nullable|date',
            'runtime' => 'nullable|string|max:255',
            'genre' => 'nullable|string|max:255',
            'director' => 'nullable|string|max:255',
            'writer' => 'nullable|string',
            'actors' => 'nullable|string',
            'plot' => 'nullable|string',
            'language' => 'nullable|string|max:255',
            'country' => 'nullable|string|max:255',
            'awards' => 'nullable|string',
            'metascore' => 'nullable|integer|min:0|max:100',
            'imdb_votes' => 'nullable|integer|min:0',
            'type' => 'nullable|string|max:50',
            'dvd' => 'nullable|string|max:50',
            'box_office' => 'nullable|string|max:50',
            'production' => 'nullable|string|max:255',
            'website' => 'nullable|string',
        ]);

        $movie = Movies::findOrFail($id);

        $movie->update($validatedData);

        return redirect()->route('backend.movies.index')->with('success', 'Movie updated successfully.');
    }

    public function destroy($id){

        $movie = Movies::findOrFail($id);

        $movie->delete();
    
        return redirect()->route('backend.movies.index')->with('success', 'Movie deleted successfully.');
    }

}



