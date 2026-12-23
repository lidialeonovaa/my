import 'package:flutter/foundation.dart';
import '../domain/movie.dart';
import '../domain/movie_repository.dart';

class MovieViewModel extends ChangeNotifier {
  final MovieRepository _repository;

  MovieViewModel(this._repository);

  List<Movie> _movies = [];
  List<Movie> get movies => _movies;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  Future<void> loadMovies() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _movies = await _repository.popular();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}