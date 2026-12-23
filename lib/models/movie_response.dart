import 'package:json_annotation/json_annotation.dart';
import 'movie_dto.dart';

part 'movie_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class MovieResponse {
  final int page;
  final List<MovieDto> results;

  const MovieResponse({
    required this.page,
    required this.results,
  });

  factory MovieResponse.fromJson(Map<String, dynamic> json) =>
      movieResponseFromJson(json);

  Map<String, dynamic> toJson() => movieResponseToJson(this);
}