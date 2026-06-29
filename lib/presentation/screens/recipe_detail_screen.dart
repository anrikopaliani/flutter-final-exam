import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models/recipe_model.dart';
import '../providers/recipe_provider.dart';

class RecipeDetailScreen extends StatelessWidget {
  final RecipeModel recipe;

  const RecipeDetailScreen({
    super.key,
    required this.recipe,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipeProvider>();
    final isFavorite = provider.isFavorite(recipe);

    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 700;

    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.name),
        actions: [
          IconButton(
            onPressed: () {
              provider.toggleFavorite(recipe);
            },
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : null,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isTablet ? 32 : 16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Hero(
                  tag: recipe.id,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      recipe.image,
                      width: double.infinity,
                      height: isTablet ? 400 : 250,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  recipe.name,
                  style: TextStyle(
                    fontSize: isTablet ? 34 : 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    Chip(
                      avatar: const Icon(Icons.public),
                      label: Text(recipe.cuisine),
                    ),
                    Chip(
                      avatar: const Icon(Icons.timer),
                      label: Text('${recipe.cookTimeMinutes} min'),
                    ),
                    Chip(
                      avatar: const Icon(Icons.star),
                      label: Text(recipe.rating.toString()),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                const Text(
                  'Ingredients',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                ...recipe.ingredients.map(
                  (ingredient) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text('• $ingredient'),
                  ),
                ),

                const SizedBox(height: 24),

                const Text(
                  'Instructions',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                ...recipe.instructions.asMap().entries.map(
                      (entry) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(
                          '${entry.key + 1}. ${entry.value}',
                          style: const TextStyle(height: 1.4),
                        ),
                      ),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}