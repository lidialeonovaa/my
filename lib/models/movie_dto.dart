import 'package:json_annotation/json_annotation.dart';

part 'movie_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class MovieDto {
  final int id;
  final String title;

  const MovieDto({
    required this.id,
    required this.title,
  });

  factory MovieDto.fromJson(Map<String, dynamic> json) => movieDtoFromJson(json);

  Map<String, dynamic> toJson() => movieDtoToJson(this);
}