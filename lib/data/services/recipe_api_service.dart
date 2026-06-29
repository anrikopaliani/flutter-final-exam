import 'package:dio/dio.dart';

import '../models/recipe_model.dart';

class RecipeApiService {
  final Dio _dio = Dio();

  Future<List<RecipeModel>> getRecipes() async {
    try {
      final response = await _dio.get('https://dummyjson.com/recipes');

      final List recipesJson = response.data['recipes'];

      return recipesJson
          .map((json) => RecipeModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to load recipes');
    }
  }
}