import 'package:flutter_test/flutter_test.dart';
import 'package:movie_app/data/movie_remote_source.dart';
import 'package:movie_app/data/movie_repository_impl.dart';
import 'package:movie_app/models/movie_details_dto.dart';
import 'package:movie_app/models/movie_dto.dart';
import 'package:movie_app/models/movie_response.dart';

class _FakeSource extends MovieRemoteSource {
  @override
  Future<MovieResponse> popular(int page) async {
    return const MovieResponse(
      page: 1,
      results: [
        MovieDto(id: 1, title: 'Фильм 1'),
        MovieDto(id: 2, title: 'Фильм 2'),
      ],
    );
  }

  @override
  Future<MovieDetailsDto> details(int id) async {
    return MovieDetailsDto(
      id: id,
      title: 'Фильм $id',
      overview: 'Описание $id',
      releaseDate: '2024-05-01',
      posterPath: '/p$id.jpg',
      originalLanguage: 'ru',
      videos: VideosDto(
        results: [
          VideoDto(
            site: 'YouTube',
            type: 'Trailer',
            official: true,
            key: 'k$id',
          ),
        ],
      ),
    );
  }
}

void main() {
  test('собирает фильмы с трейлерами', () async {
    final repository = MovieRepositoryImpl(_FakeSource());
    final movies = await repository.popular();

    expect(movies.length, 2);
    expect(movies.first.title, 'Фильм 1');
    expect(movies.first.trailerId, 'k1');
    expect(movies.first.year, '2024');
    expect(movies.first.country, 'Россия');
    expect(movies.first.image, 'https://image.tmdb.org/t/p/w500/p1.jpg');
  });
}