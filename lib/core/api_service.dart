import 'dart:convert';
import 'package:http/http.dart' as http;
import 'constants.dart';

class ApiService {
  Future<Map<String, dynamic>> getJson(String path, {Map<String, String>? params}) async {
    final q = {
      'api_key': AppConstants.apiKey,
      'language': AppConstants.defaultLanguage,
      if (params != null) ...params,
    };
    final uri = Uri.https(AppConstants.baseUrl, '${AppConstants.apiBasePath}$path', q);
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      return jsonDecode(res.body) as Map<String, dynamic>;
    }
    throw Exception('GET ${uri.toString()} failed: ${res.statusCode} ${res.body}');
  }

  Future<Map<String, dynamic>> searchMovies(String query, {int page = 1}) {
    return getJson('/search/movie', params: {
      'query': query,
      'page': '$page',
      'include_adult': 'false',
    });
  }

  Future<Map<String, dynamic>> trendingMovies({String period = 'day', int page = 1}) =>
      getJson('/trending/movie/$period', params: {'page': '$page'});

  Future<Map<String, dynamic>> nowPlaying({int page = 1}) =>
      getJson('/movie/now_playing', params: {'page': '$page'});

  Future<Map<String, dynamic>> topRated({int page = 1}) =>
      getJson('/movie/top_rated', params: {'page': '$page'});

  Future<Map<String, dynamic>> upcoming({int page = 1}) =>
      getJson('/movie/upcoming', params: {'page': '$page'});

  Future<Map<String, dynamic>> movieDetails(int id) => getJson('/movie/$id');
  Future<Map<String, dynamic>> movieCredits(int id) => getJson('/movie/$id/credits');
  Future<Map<String, dynamic>> movieVideos(int id) => getJson('/movie/$id/videos');
  Future<Map<String, dynamic>> genres() => getJson('/genre/movie/list');
}