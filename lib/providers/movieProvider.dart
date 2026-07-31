import 'package:flutter/material.dart';
import '../models/movie.dart';

class MovieProvider extends ChangeNotifier {
  // Master list of all available movies
  final List<Movie> _movies = [
    const Movie(
      title: "Interstellar",
      releaseDate: "2014",
      imageUrl: "assets/images/interstellar.jpg",
    ),
    const Movie(
      title: "Inception",
      releaseDate: "2010",
      imageUrl: "assets/images/inception.jpg",
    ),
    const Movie(
      title: "The Dark Knight",
      releaseDate: "2008",
      imageUrl: "assets/images/darkknights.jpg",
    ),
    const Movie(
      title: "Avengers: Endgame",
      releaseDate: "2019",
      imageUrl: "assets/images/endgame.jpg",
    ),
    const Movie(
      title: "Avatar",
      releaseDate: "2009",
      imageUrl: "assets/images/avatar.jpg",
    ),
    const Movie(
      title: "Kunfu Panda",
      releaseDate: "2009",
      imageUrl: "assets/images/panda.jpg",
    ),
  ];

  
  final List<Movie> _favoriteMovies = [];


  List<Movie> get movies => _movies;

  List<Movie> get favoriteMovies => _favoriteMovies;

  int get favoriteCount => _favoriteMovies.length;

 
  bool isFavorite(Movie movie) {
    return _favoriteMovies.contains(movie);
  }


  void toggleFavorite(Movie movie) {
    if (_favoriteMovies.contains(movie)) {
      _favoriteMovies.remove(movie);
    } else {
      _favoriteMovies.add(movie);
    }

    notifyListeners();
  }

  void removeFavorite(Movie movie) {
    _favoriteMovies.remove(movie);
    notifyListeners();
  }

  // Clear all favorites
  void clearFavorites() {
    _favoriteMovies.clear();
    notifyListeners();
  }
}