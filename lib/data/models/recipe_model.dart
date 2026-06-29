class RecipeModel {
  final int id;
  final String name;
  final String image;
  final String cuisine;
  final double rating;
  final int cookTimeMinutes;
  final List<String> ingredients;
  final List<String> instructions;

  RecipeModel({
    required this.id,
    required this.name,
    required this.image,
    required this.cuisine,
    required this.rating,
    required this.cookTimeMinutes,
    required this.ingredients,
    required this.instructions,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      cuisine: json['cuisine'],
      rating: (json['rating'] as num).toDouble(),
      cookTimeMinutes: json['cookTimeMinutes'],
      ingredients: List<String>.from(json['ingredients']),
      instructions: List<String>.from(json['instructions']),
    );
  }
}