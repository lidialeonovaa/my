class Movie {
  final String title;
  final String? trailerId;
  final String year;
  final String country;
  final String image;
  final String? overview;

  const Movie({
    required this.title,
    required this.year,
    required this.country,
    required this.image,
    this.trailerId,
    this.overview,
  });
}