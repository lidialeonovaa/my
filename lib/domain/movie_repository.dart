import 'movie.dart';

abstract class MovieRepository {
  Future<List<Movie>> popular();
  Future<Movie> details(int id);
}