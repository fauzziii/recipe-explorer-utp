import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoriteService {
  static const String _key = 'favorites';

  /// Ambil semua resep favorit dari local storage
  Future<List<Meal>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);

    if (raw == null || raw.isEmpty) return [];

    try {
      final list = jsonDecode(raw) as List;
      return list
          .map((item) => Meal.fromJson(Map<String, dynamic>.from(item)))
          .toList();
    } catch (_) {
      return [];
    }
  }

  /// Tambah / hapus favorit (toggle)
  /// Mengembalikan true jika sekarang jadi favorit, false jika dihapus
  Future<bool> toggleFavorite(Meal meal) async {
    final favorites = await getFavorites();
    final exists = favorites.any((m) => m.id == meal.id);

    if (exists) {
      favorites.removeWhere((m) => m.id == meal.id);
    } else {
      favorites.add(meal);
    }

    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(favorites.map((m) => m.toJson()).toList());
    await prefs.setString(_key, encoded);

    return !exists;
  }

  /// Cek apakah sebuah resep sudah jadi favorit
  Future<bool> isFavorite(String id) async {
    final favorites = await getFavorites();
    return favorites.any((m) => m.id == id);
  }
}
