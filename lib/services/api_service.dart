import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/meal.dart';

class ApiService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  /// Cari resep berdasarkan kata kunci
  /// Melempar Exception jika gagal agar bisa ditangkap di UI
  Future<List<Meal>> searchMeals(String query) async {
    final url = Uri.parse('$baseUrl/search.php?s=$query');
    try {
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception('Gagal memuat data (kode ${response.statusCode})');
      }

      final data = jsonDecode(response.body);

      // TheMealDB mengembalikan { "meals": null } jika tidak ada hasil
      if (data['meals'] == null) return [];

      return (data['meals'] as List)
          .map((item) => Meal.fromJson(item))
          .toList();
    } catch (e) {
      throw Exception('Tidak dapat terhubung ke server: $e');
    }
  }

  /// Ambil detail satu resep berdasarkan ID
  Future<Meal?> getMealById(String id) async {
    final url = Uri.parse('$baseUrl/lookup.php?i=$id');
    final response = await http.get(url).timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) return null;

    final data = jsonDecode(response.body);
    if (data['meals'] == null) return null;

    return Meal.fromJson(data['meals'][0]);
  }
}
