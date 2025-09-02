import 'package:flutter/foundation.dart';
import '../core/api_service.dart';
import '../models/movie.dart';

class MovieProvider with ChangeNotifier {
  final ApiService _api = ApiService();
  bool loading = false;
  String? error;

  List<Movie> trending = [];
  List<Movie> nowPlaying = [];
  List<Movie> topRated = [];
  List<Movie> upcoming = [];

  Future<void> loadHome() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      final t = await _api.trendingMovies();
      final n = await _api.nowPlaying();
      final tr = await _api.topRated();
      final u = await _api.upcoming();

      trending = (t['results'] as List).map((e) => Movie.fromJson(e)).toList();
      nowPlaying = (n['results'] as List).map((e) => Movie.fromJson(e)).toList();
      topRated = (tr['results'] as List).map((e) => Movie.fromJson(e)).toList();
      upcoming = (u['results'] as List).map((e) => Movie.fromJson(e)).toList();
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}