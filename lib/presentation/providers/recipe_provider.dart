import 'package:flutter/material.dart';

import '../../data/models/recipe_model.dart';
import '../../data/services/recipe_api_service.dart';

class RecipeProvider extends ChangeNotifier {
  final RecipeApiService _apiService = RecipeApiService();

  List<RecipeModel> _allRecipes = [];
  List<RecipeModel> _filteredRecipes = [];
  final List<RecipeModel> _favorites = [];

  bool _isLoading = false;
  bool _isDarkMode = false;
  String? _error;
  String _selectedCuisine = 'All';

  List<RecipeModel> get recipes => _filteredRecipes;
  List<RecipeModel> get favorites => _favorites;
  bool get isLoading => _isLoading;
  bool get isDarkMode => _isDarkMode;
  String? get error => _error;
  String get selectedCuisine => _selectedCuisine;

  List<String> get cuisines {
    final cuisineSet = _allRecipes.map((recipe) => recipe.cuisine).toSet().toList();
    cuisineSet.sort();
    return ['All', ...cuisineSet];
  }

  Future<void> fetchRecipes() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _allRecipes = await _apiService.getRecipes();
      _filteredRecipes = _allRecipes;
    } catch (e) {
      _error = 'Recipes could not be loaded';
    }

    _isLoading = false;
    notifyListeners();
  }

  void searchRecipes(String query) {
    List<RecipeModel> results = _allRecipes;

    if (_selectedCuisine != 'All') {
      results = results
          .where((recipe) => recipe.cuisine == _selectedCuisine)
          .toList();
    }

    if (query.isNotEmpty) {
      results = results
          .where(
            (recipe) =>
                recipe.name.toLowerCase().contains(query.toLowerCase()) ||
                recipe.cuisine.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    }

    _filteredRecipes = results;
    notifyListeners();
  }

  void filterByCuisine(String cuisine) {
    _selectedCuisine = cuisine;

    if (cuisine == 'All') {
      _filteredRecipes = _allRecipes;
    } else {
      _filteredRecipes = _allRecipes
          .where((recipe) => recipe.cuisine == cuisine)
          .toList();
    }

    notifyListeners();
  }

  bool isFavorite(RecipeModel recipe) {
    return _favorites.any((item) => item.id == recipe.id);
  }

  void toggleFavorite(RecipeModel recipe) {
    if (isFavorite(recipe)) {
      _favorites.removeWhere((item) => item.id == recipe.id);
    } else {
      _favorites.add(recipe);
    }

    notifyListeners();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
}