import 'genre.dart';
import 'movie.dart';

class MovieDetail {
  final int id;
  final String title;
  final String? posterPath;
  final String? backdropPath;
  final String overview;
  final String? releaseDate;
  final double voteAverage;
  final int? runtime;
  final List<Genre> genres;

  MovieDetail({
    required this.id,
    required this.title,
    this.posterPath,
    this.backdropPath,
    required this.overview,
    this.releaseDate,
    required this.voteAverage,
    this.runtime,
    required this.genres,
  });

  factory MovieDetail.fromJson(Map<String, dynamic> json) => MovieDetail(
        id: json['id'],
        title: json['title'] ?? '',
        posterPath: json['poster_path'],
        backdropPath: json['backdrop_path'],
        overview: json['overview'] ?? '',
        releaseDate: json['release_date'],
        voteAverage: (json['vote_average'] is num) ? (json['vote_average'] as num).toDouble() : 0.0,
        runtime: json['runtime'],
        genres: (json['genres'] as List? ?? []).map((e) => Genre.fromJson(e)).toList(),
      );

  Movie toMovie() => Movie(
        id: id,
        title: title,
        posterPath: posterPath,
        backdropPath: backdropPath,
        overview: overview,
        releaseDate: releaseDate,
        voteAverage: voteAverage,
      );
}