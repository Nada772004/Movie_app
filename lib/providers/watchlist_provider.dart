import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import '../models/movie.dart';

class WatchlistProvider with ChangeNotifier {
  static const String boxName = 'watchlistBox';
  late Box _box;

  List<Movie> _items = [];
  List<Movie> get items => _items;

  Future<void> init() async {
    _box = Hive.box(boxName);
    _loadFromBox();
  }

  void _loadFromBox() {
    final vals = _box.values.toList();
    _items = vals.map((v) {
      try {
        final map = Map<String, dynamic>.from(v as Map);
        return Movie.fromJson(map);
      } catch (e) {
        return Movie.fromJson(Map<String, dynamic>.from(v));
      }
    }).toList();
    notifyListeners();
  }

  bool contains(int id) => _items.any((m) => m.id == id);

  Future<void> add(Movie m) async {
    if (contains(m.id)) return;
    await _box.put(m.id.toString(), m.toJson());
    _loadFromBox();
  }

  Future<void> remove(int id) async {
    await _box.delete(id.toString());
    _loadFromBox();
  }
}