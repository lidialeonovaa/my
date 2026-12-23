part of 'movie_details_dto.dart';

MovieDetailsDto movieDetailsDtoFromJson(Map<String, dynamic> json) =>
    MovieDetailsDto(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      overview: json['overview'] as String?,
      releaseDate: json['release_date'] as String?,
      posterPath: json['poster_path'] as String?,
      originalLanguage: json['original_language'] as String?,
      videos: json['videos'] == null
          ? null
          : VideosDto.fromJson(json['videos'] as Map<String, dynamic>),
    );

Map<String, dynamic> movieDetailsDtoToJson(MovieDetailsDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'overview': instance.overview,
      'release_date': instance.releaseDate,
      'poster_path': instance.posterPath,
      'original_language': instance.originalLanguage,
      'videos': instance.videos,
    };

VideosDto videosDtoFromJson(Map<String, dynamic> json) => VideosDto(
      results: (json['results'] as List<dynamic>)
          .map((e) => VideoDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> videosDtoToJson(VideosDto instance) =>
    <String, dynamic>{
      'results': instance.results,
    };

VideoDto videoDtoFromJson(Map<String, dynamic> json) => VideoDto(
      site: json['site'] as String?,
      type: json['type'] as String?,
      key: json['key'] as String?,
      official: json['official'] as bool?,
    );

Map<String, dynamic> videoDtoToJson(VideoDto instance) => <String, dynamic>{
      'site': instance.site,
      'type': instance.type,
      'key': instance.key,
      'official': instance.official,
    };