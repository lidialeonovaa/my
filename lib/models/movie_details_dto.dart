import 'package:json_annotation/json_annotation.dart';

part 'movie_details_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class MovieDetailsDto {
  final int id;
  final String title;
  final String? overview;
  final String? releaseDate;
  final String? posterPath;
  final String? originalLanguage;
  final VideosDto? videos;

  const MovieDetailsDto({
    required this.id,
    required this.title,
    this.overview,
    this.releaseDate,
    this.posterPath,
    this.originalLanguage,
    this.videos,
  });

  factory MovieDetailsDto.fromJson(Map<String, dynamic> json) =>
      movieDetailsDtoFromJson(json);

  Map<String, dynamic> toJson() => movieDetailsDtoToJson(this);
}

@JsonSerializable()
class VideosDto {
  final List<VideoDto> results;

  const VideosDto({required this.results});

  factory VideosDto.fromJson(Map<String, dynamic> json) =>
      videosDtoFromJson(json);

  Map<String, dynamic> toJson() => videosDtoToJson(this);
}

@JsonSerializable()
class VideoDto {
  final String? site;
  final String? type;
  final String? key;
  final bool? official;

  const VideoDto({
    this.site,
    this.type,
    this.key,
    this.official,
  });

  factory VideoDto.fromJson(Map<String, dynamic> json) =>
      videoDtoFromJson(json);

  Map<String, dynamic> toJson() => videoDtoToJson(this);
}