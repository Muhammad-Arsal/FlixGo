<?php


namespace App\Http\Controllers\backend;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Str;
use App\Models\Movies;
use Carbon\Carbon;
use Illuminate\Support\Facades\Log;

class BulkController extends Controller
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
        $this->module_name = 'moviesbulk';

        // directory path of the module
        $this->module_path = 'moviesbulk';

        // module icon
        $this->module_icon = 'fa-solid fa-cubes';

        // module model name, path
        $this->module_model = "App\Models\Movies";
    }

    public function bulkIndex(){
        $module_title = $this->module_title;
        $module_name = $this->module_name;
        $module_path = $this->module_path;
        $module_icon = $this->module_icon;
        $module_model = $this->module_model;
        $module_name_singular = Str::singular($module_name);

        $module_action = 'List';

        $allMovies = Movies::orderBy('created_at', 'desc')->paginate(10);

        return  view("backend.movies.bulkindex",  compact('allMovies', 'module_title', 'module_name', 'module_path', 'module_icon', 'module_action', 'module_name_singular'));   
    }

    public function create(){
        $module_title = $this->module_title;
        $module_name = $this->module_name;
        $module_path = $this->module_path;
        $module_icon = $this->module_icon;
        $module_model = $this->module_model;
        $module_name_singular = Str::singular($module_name);

        $module_action = 'Create';

        return view("backend.movies.bulkcreate", compact('module_title', 'module_name', 'module_path', 'module_icon', 'module_action', 'module_name_singular'));

    }

    public function bulkUpload(Request $request)
    {
        $request->validate([
            'movie_count' => 'required|integer|min:1',
            'genres' => 'required|string',
            'year_range' => 'nullable|string|regex:/^\d{4}-\d{4}$/',
        ]);
    
        $movieCount = (int) $request->input('movie_count');
        $inputGenres = explode(',', $request->input('genres'));
        $inputGenres = array_map('trim', $inputGenres);
        $yearRange = $request->input('year_range');
    
        $fromYear = null;
        $toYear = null;
        if ($yearRange) {
            [$fromYear, $toYear] = explode('-', $yearRange);
            $fromYear = (int) $fromYear;
            $toYear = (int) $toYear;
        }
    
        $apiKey = env('TMDB_API_KEY');
        $movies = [];
        $retryLimit = 50;
        $retryCount = 0;
    
        $genresResponse = Http::get("https://api.themoviedb.org/3/genre/movie/list", [
            'api_key' => $apiKey,
            'language' => 'en-US',
        ]);
    
        if (!$genresResponse->successful()) {
            return redirect()->back()->with('error', 'Failed to fetch genres from TMDb.');
        }
    
        $genreMapping = [];
        foreach ($genresResponse->json('genres') as $genre) {
            $genreMapping[$genre['name']] = $genre['id'];
        }
    
        $selectedGenreIds = [];
        foreach ($inputGenres as $genre) {
            if (isset($genreMapping[$genre])) {
                $selectedGenreIds[] = $genreMapping[$genre];
            }
        }
    
        if (empty($selectedGenreIds)) {
            return redirect()->back()->with('error', 'No matching genres found in TMDb.');
        }
    
        while (count($movies) < $movieCount && $retryCount < $retryLimit) {
            $retryCount++;
            $randomYear = ($fromYear && $toYear) ? rand($fromYear, $toYear) : rand(2000, date('Y'));
    
            Log::info("Fetching movies for year: $randomYear, Total movies collected: " . count($movies));
    
            $searchResponse = Http::get("https://api.themoviedb.org/3/discover/movie", [
                'api_key' => $apiKey,
                'language' => 'en-US',
                'include_adult' => false,
                'page' => rand(1, 100), // Wider range of pages
                'primary_release_date.gte' => ($fromYear ?? 2000) . '-01-01',
                'primary_release_date.lte' => ($toYear ?? date('Y')) . '-12-31',
                'with_genres' => implode(',', $selectedGenreIds),
            ]);                    
    
            if ($searchResponse->successful() && !empty($searchResponse->json('results'))) {
                $fetchedMovies = $searchResponse->json('results');
    
                foreach ($fetchedMovies as $movie) {
                    if (count($movies) >= $movieCount) break;
    
                    if (Movies::where('title', $movie['title'])->exists()) {
                        continue; 
                    }
    
                    usleep(500000);
    
                    $movieId = $movie['id'];
                    $detailsResponse = Http::get("https://api.themoviedb.org/3/movie/{$movieId}", [
                        'api_key' => $apiKey,
                        'language' => 'en-US',
                    ]);
    
                    $creditsResponse = Http::get("https://api.themoviedb.org/3/movie/{$movieId}/credits", [
                        'api_key' => $apiKey,
                    ]);
    
                    $trailerResponse = Http::get("https://api.themoviedb.org/3/movie/{$movieId}/videos", [
                        'api_key' => $apiKey,
                    ]);
    
                    if ($detailsResponse->successful()) {
                        $movieDetails = $detailsResponse->json();
                        $credits = $creditsResponse->successful() ? $creditsResponse->json() : [];
                        $trailerData = $trailerResponse->successful() ? $trailerResponse->json('results') : [];
    
                        $directors = collect($credits['crew'])->where('job', 'Director')->pluck('name')->implode(', ');
                        $writers = collect($credits['crew'])->where('job', 'Writer')->pluck('name')->implode(', ');
                        $actors = collect($credits['cast'])->take(5)->pluck('name')->implode(', ');
    
                        $releasedDate = isset($movieDetails['release_date']) ? Carbon::parse($movieDetails['release_date'])->format('Y-m-d') : null;
    
                        $trailerUrl = null;
                        foreach ($trailerData as $video) {
                            if ($video['site'] === 'YouTube' && $video['type'] === 'Trailer') {
                                $trailerUrl = "https://www.youtube.com/watch?v=" . $video['key'];
                                break;
                            }
                        }

                        $genres = array_column($movieDetails['genres'], 'name');
                        $genreList = implode(', ', $genres);
                        $prominentGenre = $genres[0] ?? null;

                        Movies::create([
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
                            'imdb_id' => $movieDetails['imdb_id'],
                            'type' => 'movie',
                            'dvd' => 'N/A',
                            'box_office' => 'N/A',
                            'production' => isset($movieDetails['production_companies'][0]['name']) ? $movieDetails['production_companies'][0]['name'] : 'N/A',
                            'website' => $movieDetails['homepage'] ?? 'N/A',
                            'trailer' => $trailerUrl,
                        ]);
    
                        $movies[] = $movieDetails;
                    }
                }
            }
        }
    
        return redirect()->back()->with('success', count($movies) . ' Movies added successfully!');
    }
    
}
