class Meal {
  final String id;
  final String name;
  final String thumbnail;
  final String category;
  final String area;
  final String instructions;
  final List<String> ingredients;

  Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.category,
    required this.area,
    required this.instructions,
    required this.ingredients,
  });

  /// Konversi JSON dari API TheMealDB → objek Meal
  factory Meal.fromJson(Map<String, dynamic> json) {
    // Ekstrak bahan & takaran dari field strIngredient1..20 + strMeasure1..20
    final ingredients = <String>[];
    for (int i = 1; i <= 20; i++) {
      final ing = json['strIngredient$i'];
      final measure = json['strMeasure$i'];
      if (ing != null && ing.toString().trim().isNotEmpty) {
        final m = (measure ?? '').toString().trim();
        ingredients.add(m.isEmpty ? ing.toString() : '$m ${ing.toString()}');
      }
    }

    return Meal(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? 'Tanpa Nama',
      thumbnail: json['strMealThumb'] ?? '',
      category: json['strCategory'] ?? '-',
      area: json['strArea'] ?? '-',
      instructions: json['strInstructions'] ?? 'Tidak ada instruksi.',
      ingredients: ingredients,
    );
  }

  /// Konversi objek Meal → JSON (untuk disimpan di SharedPreferences)
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'idMeal': id,
      'strMeal': name,
      'strMealThumb': thumbnail,
      'strCategory': category,
      'strArea': area,
      'strInstructions': instructions,
    };
    // Simpan ingredients sebagai field terpisah agar bisa dibaca ulang
    for (int i = 0; i < ingredients.length; i++) {
      map['strIngredient${i + 1}'] = ingredients[i];
    }
    return map;
  }
}
