import 'package:flutter/foundation.dart';
import '../core/api_service.dart';
import '../models/movie_detail.dart';
import '../models/cast.dart';
import '../models/crew.dart';
import '../models/video.dart';

class MovieDetailProvider with ChangeNotifier {
  final ApiService _api = ApiService();
  final int movieId;

  MovieDetailProvider(this.movieId);

  bool loading = false;
  String? error;

  MovieDetail? detail;
  List<Cast> cast = [];
  List<Crew> crew = [];
  Video? trailer; 
  
  Future<void> fetchAll() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      final d = await _api.movieDetails(movieId);
      final c = await _api.movieCredits(movieId);
      final v = await _api.movieVideos(movieId);

      detail = MovieDetail.fromJson(d);
      cast = (c['cast'] as List).map((e) => Cast.fromJson(e)).toList();
      crew = (c['crew'] as List).map((e) => Crew.fromJson(e)).toList();

      final videos = (v['results'] as List).map((e) => Video.fromJson(e)).where((vid) => vid.site.toLowerCase() == 'youtube').toList();
      Video? selected = videos.firstWhere((x) => x.type.toLowerCase() == 'trailer', orElse: () => videos.isNotEmpty ? videos.first : Video(id: '', key: '', name: '', site: '', type: ''));
      if (selected.key.isNotEmpty) {
        trailer = selected;
      }
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  List<Crew> get directors => crew.where((c) => (c.job ?? '').toLowerCase() == 'director').toList();
}