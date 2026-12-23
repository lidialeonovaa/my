import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import '../models/movie_details_dto.dart';
import '../models/movie_response.dart';

class MovieRemoteSource {
  final http.Client _http;

  MovieRemoteSource({http.Client? httpClient})
      : _http = httpClient ?? http.Client();

  String get _apiKey => dotenv.env['API_KEY'] ?? '';

  Future<MovieResponse> popular(int page) async {
    final url = Uri.parse(
      'https://api.themoviedb.org/3/movie/popular?api_key=$_apiKey&language=ru-RU&page=$page',
    );

    final response = await _http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Ошибка запроса popular: ${response.statusCode}');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return MovieResponse.fromJson(body);
  }

  Future<MovieDetailsDto> details(int id) async {
    final url = Uri.parse(
      'https://api.themoviedb.org/3/movie/$id?api_key=$_apiKey&language=ru-RU&append_to_response=videos',
    );

    final response = await _http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Ошибка запроса details: ${response.statusCode}');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final dto = MovieDetailsDto.fromJson(body);

    if (dto.overview != null && dto.overview!.isNotEmpty) {
      return dto;
    }

    final englishUrl = Uri.parse(
      'https://api.themoviedb.org/3/movie/$id?api_key=$_apiKey&language=en-US',
    );

    final englishResponse = await _http.get(englishUrl);

    if (englishResponse.statusCode == 200) {
      final englishBody =
          jsonDecode(englishResponse.body) as Map<String, dynamic>;
      final englishDto = MovieDetailsDto.fromJson(englishBody);

      return MovieDetailsDto(
        id: dto.id,
        title: dto.title,
        overview: englishDto.overview,
        releaseDate: dto.releaseDate,
        posterPath: dto.posterPath,
        originalLanguage: dto.originalLanguage,
        videos: dto.videos,
      );
    }

    return dto;
  }
}