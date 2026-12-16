// Recipe suggested from ingredients that are close to expiry.
// Tables: recipes + recipe_ingredients + recipe_steps.
class RecipeIngredient {
  final String name;
  final String amount;
  final bool inStock; // the user already has it

  const RecipeIngredient({
    required this.name,
    required this.amount,
    this.inStock = false,
  });

  factory RecipeIngredient.fromJson(Map<String, dynamic> json) {
    return RecipeIngredient(
      name: (json['name'] ?? '').toString(),
      amount: (json['amount'] ?? '').toString(),
      inStock: json['in_stock'] == true || json['in_stock'] == 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'amount': amount, 'in_stock': inStock};
  }
}

class Recipe {
  final int id;
  final String name;
  final String imageName;
  final int minutes;
  final int servings;
  final String difficulty; // ง่าย | ปานกลาง | ยาก
  final String type; // savory | dessert
  final String matchText; // ใช้วัตถุดิบที่มีอยู่
  final List<RecipeIngredient> ingredients;
  final List<String> steps;

  const Recipe({
    required this.id,
    required this.name,
    required this.imageName,
    required this.minutes,
    required this.servings,
    required this.difficulty,
    required this.type,
    required this.matchText,
    this.ingredients = const [],
    this.steps = const [],
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    final dynamic ing = json['ingredients'];
    final dynamic st = json['steps'];
    return Recipe(
      id: _toInt(json['id']),
      name: (json['name'] ?? '').toString(),
      imageName: (json['image_name'] ?? '').toString(),
      minutes: _toInt(json['minutes']),
      servings: _toInt(json['servings']),
      difficulty: (json['difficulty'] ?? '').toString(),
      type: (json['type'] ?? 'savory').toString(),
      matchText: (json['match_text'] ?? '').toString(),
      ingredients: ing is List
          ? ing
              .map((e) => RecipeIngredient.fromJson(e as Map<String, dynamic>))
              .toList()
          : [],
      steps: st is List ? st.map((e) => e.toString()).toList() : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image_name': imageName,
      'minutes': minutes,
      'servings': servings,
      'difficulty': difficulty,
      'type': type,
      'match_text': matchText,
      'ingredients': ingredients.map((e) => e.toJson()).toList(),
      'steps': steps,
    };
  }

  static int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
