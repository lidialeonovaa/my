import '../domain/movie.dart';
import '../domain/movie_repository.dart';
import '../models/movie_details_dto.dart';
import 'movie_remote_source.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteSource _remoteSource;

  MovieRepositoryImpl(this._remoteSource);

  @override
  Future<List<Movie>> popular() async {
    final response = await _remoteSource.popular(1);
    final result = <Movie>[];

    for (final item in response.results) {
      final details = await _remoteSource.details(item.id);
      final movie = _mapDetails(details);
      if (movie.trailerId != null && movie.trailerId!.isNotEmpty) {
        result.add(movie);
      }
    }

    return result;
  }

  @override
  Future<Movie> details(int id) async {
    final details = await _remoteSource.details(id);
    return _mapDetails(details);
  }

  Movie _mapDetails(MovieDetailsDto dto) {
    String? trailerId;
    final videos = dto.videos?.results ?? const <VideoDto>[];

    for (final video in videos) {
      if (video.site == 'YouTube' &&
          video.type == 'Trailer' &&
          (video.key?.isNotEmpty ?? false)) {
        trailerId = video.key;
        break;
      }
    }

    final year = (dto.releaseDate != null && dto.releaseDate!.length >= 4)
        ? dto.releaseDate!.substring(0, 4)
        : '';

    final country = switch (dto.originalLanguage) {
      'ru' => 'Россия',
      'en' => 'США',
      _ => dto.originalLanguage ?? '',
    };

    final image = dto.posterPath != null
        ? 'https://image.tmdb.org/t/p/w500${dto.posterPath}'
        : '';

    return Movie(
      title: dto.title,
      trailerId: trailerId,
      year: year,
      country: country,
      image: image,
      overview: dto.overview,
    );
  }
}