<?php

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\Movies;
use App\Models\Reviews;
use App\Models\Consumer;
use App\Models\Watchlist;
use Illuminate\Support\Facades\Storage;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;


class FrontendController extends Controller
{
    /**
     * Retrieves the view for the index page of the frontend.
     *
     * @return \Illuminate\Contracts\View\View
     */
    public function index()
    {
        $new_movies_for_carousel = Movies::orderBy('ratings', 'desc')->take(10)->get();

        $newly_added = Movies::orderBy('created_at', 'desc')->take(10)->get();

        $likedGenres = Auth::guard('consumer')->user()->liked_genre ?? null;

        if (!empty($likedGenres)) {
            $recommended_for_you = Movies::whereIn('prominent_genre', $likedGenres)
                ->inRandomOrder()
                ->take(6)
                ->get();
        } else {
            $recommended_for_you = Movies::inRandomOrder()->take(6)->get();
        }
        

        $animation = Movies::where('genre', 'LIKE', '%Animation%')->take(18)->get();

        return view('frontend.index', compact('new_movies_for_carousel', 'newly_added', 'recommended_for_you', 'animation'));
    }
    
    public function catalog(Request $request)
    {
        $genre = $request->query('genre');

        $query = Movies::orderBy('created_at', 'desc');

        if ($genre) {
            $query->where('prominent_genre', 'LIKE', "%{$genre}%");
        }

        $all_movies = $query->paginate(30);

        $likedGenres = Auth::guard('consumer')->user()->liked_genre ?? null;

        if (!empty($likedGenres)) {
            $recommended_for_you = Movies::whereIn('prominent_genre', $likedGenres)
                ->inRandomOrder()
                ->take(6)
                ->get();
        } else {
            $recommended_for_you = Movies::inRandomOrder()->take(6)->get();
        }
        

        return view('frontend.catalog', compact('all_movies', 'recommended_for_you', 'genre'));
    }

    public function detail($id){
        $movie = Movies::find($id);

        if (!$movie) {
            abort(404);
        }

        $likedGenres = Auth::guard('consumer')->user()->liked_genre ?? null;

        if (!empty($likedGenres)) {
            $recommended_for_you = Movies::whereIn('prominent_genre', $likedGenres)
                ->inRandomOrder()
                ->take(6)
                ->get();
        } else {
            $recommended_for_you = Movies::inRandomOrder()->take(6)->get();
        }
        

        $reviews = Reviews::where('movie_id', $id)->get();

        return view('frontend.detail', compact('movie','recommended_for_you', 'reviews'));
    }

    public function filter(Request $request)
    {
        $genre = $request->input('genre');
        $imdbMin = $request->input('imdb_min');
        $imdbMax = $request->input('imdb_max');
        $yearMin = $request->input('year_min');
        $yearMax = $request->input('year_max');

        $movies = Movies::query();

        if ($genre) {
            $movies->where('prominent_genre', 'LIKE', '%' . $genre . '%');
        }        

        if ($imdbMin && $imdbMax) {
            $movies->whereBetween('imdb_rating', [(float)$imdbMin, (float)$imdbMax]);
        }

        if ($yearMin && $yearMax) {
            $movies->whereBetween('year', [(int)$yearMin, (int)$yearMax]);
        }

        $all_movies = $movies->paginate(30);

        $likedGenres = Auth::guard('consumer')->user()->liked_genre ?? null;

        if (!empty($likedGenres)) {
            $recommended_for_you = Movies::whereIn('prominent_genre', $likedGenres)
                ->inRandomOrder()
                ->take(6)
                ->get();
        } else {
            $recommended_for_you = Movies::inRandomOrder()->take(6)->get();
        }
        

        return view('frontend.catalog', compact('all_movies', 'genre', 'recommended_for_you'));
    }

    public function search(Request $request)
    {
        $query = $request->input('query');

        $all_movies = Movies::where(function ($q) use ($query) {
                $q->where('title', 'LIKE', '%' . $query . '%')
                ->orWhere('prominent_genre', 'LIKE', '%' . $query . '%');
            })
            ->paginate(30);

        $likedGenres = Auth::guard('consumer')->user()->liked_genre ?? null;

        if (!empty($likedGenres)) {
            $recommended_for_you = Movies::whereIn('prominent_genre', $likedGenres)
                ->inRandomOrder()
                ->take(6)
                ->get();
        } else {
            $recommended_for_you = Movies::inRandomOrder()->take(6)->get();
        }

        return view('frontend.catalog', compact('all_movies', 'query', 'recommended_for_you'));
    }


    public function faq(){
        return view('frontend.faq');
    }

    public function reviewStore(Request $request, $id)
    {
        $request->validate([
            'movie_id' => 'required|integer',
            'title' => 'required|string|max:255',
            'review' => 'required|string',
            'rating' => 'required|numeric|min:0|max:10',
        ]);

        Reviews::create([
            'user_id' =>  Auth::guard('consumer')->id() ?? null,
            'movie_id' => $request->movie_id,
            'title' => $request->title,
            'review' => $request->review,
            'rating' => $request->rating,
        ]);

        $movie = Movies::find($id);

        $likedGenres = Auth::guard('consumer')->user()->liked_genre ?? null;

        if (!empty($likedGenres)) {
            $recommended_for_you = Movies::whereIn('prominent_genre', $likedGenres)
                ->inRandomOrder()
                ->take(6)
                ->get();
        } else {
            $recommended_for_you = Movies::inRandomOrder()->take(6)->get();
        }
        

        $reviews = Reviews::where('movie_id', $id)->get();

        return redirect()->route('detail', compact('id'));
    }

    public function profilePage()
    {
        $currentUser = auth('consumer')->user();
        return view('frontend.profile', compact('currentUser'));
    }

    public function profileStore(Request $request, $id)
    {
        $consumer = Consumer::findOrFail($id);
    
        $validated = $request->validate([
            'name' => 'required|string|max:255',
        ]);
    
        $consumer->name = $validated['name'];

        if ($request->has('genres')) {
            $consumer->liked_genre = is_array($request->genres) ? $request->genres : [];
        }else{
            $consumer->liked_genre = null;
        }
    
        if ($request->hasFile('profile_image')) {
            if ($consumer->profile_image) {
                Storage::delete('public/profile_images/' . $consumer->profile_image);
            }
    
            $image = $request->file('profile_image');
            $filename = uniqid() . '.' . $image->getClientOriginalExtension();
            $image->storeAs('public/profile_images', $filename);
            $consumer->profile_image = $filename;
        }
    
        $consumer->save();
    
        return redirect()->back()->with('success', 'Profile updated successfully!');
    }

    public function storeWatchlist($id)
    {
        $consumer = Auth::guard('consumer')->user();
    
        $consumer->watchlist()->syncWithoutDetaching([$id]);
    
        return redirect()->back();
    }

    public function showWatchlist()
    {
        $consumer = Auth::guard('consumer')->user()->load('watchlist');

        $all_movies = $consumer->watchlist()->paginate(30);

        return view('frontend.watchlist', compact('all_movies'));
    }

    public function removeWatchlist($id)
    {
        $consumer = Auth::guard('consumer')->user();

        $consumer->watchlist()->detach($id);

        return redirect()->back();
    }
    
}
