import 'dart:async';
import 'package:flutter/foundation.dart';
import '../core/api_service.dart';
import '../models/movie.dart';

class SearchProvider with ChangeNotifier {
  final ApiService _api = ApiService();
  Timer? _debounce;
  bool searching = false;
  String query = '';
  List<Movie> results = [];

  void search(String q) {
    query = q;
    _debounce?.cancel();
    if (q.trim().isEmpty) {
      results = [];
      notifyListeners();
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 400), () async {
      searching = true;
      notifyListeners();
      try {
        final res = await _api.searchMovies(q);
        results = (res['results'] as List).map((e) => Movie.fromJson(e)).toList();
      } catch (e) {
        // ignore errors for simplicity
      } finally {
        searching = false;
        notifyListeners();
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}