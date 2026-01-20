import 'package:hive_flutter/hive_flutter.dart';
import 'package:posh_assignment/features/recipes/data/models/recipe_model.dart';

class LocalStorageService {
  static const String _recipeCacheBoxName = 'recipe_cache';
  static const String _favoritesBoxName = 'favorites';

  Box<RecipeModel>? _cacheBox;
  Box<String>? _favBox;

  /// Initialize Hive and open boxes
  Future<void> init() async {
    await Hive.initFlutter();
    
    // Register adapters if not already registered
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(RecipeModelAdapter());
    }

    _cacheBox = await Hive.openBox<RecipeModel>(_recipeCacheBoxName);
    _favBox = await Hive.openBox<String>(_favoritesBoxName);
  }

  /// Cache a recipe
  Future<void> cacheRecipe(RecipeModel recipe) async {
    await _cacheBox?.put(recipe.idMeal, recipe);
  }

  /// Get cached recipe by ID
  RecipeModel? getCachedRecipe(String id) {
    return _cacheBox?.get(id);
  }

  /// Get all cached recipes
  List<RecipeModel> getAllCachedRecipes() {
    return _cacheBox?.values.toList() ?? [];
  }

  /// Clear recipe cache
  Future<void> clearCache() async {
    await _cacheBox?.clear();
  }

  /// Add recipe to favorites
  Future<void> addFavorite(String recipeId) async {
    await _favBox?.put(recipeId, recipeId);
  }

  /// Remove recipe from favorites
  Future<void> removeFavorite(String recipeId) async {
    await _favBox?.delete(recipeId);
  }

  /// Check if recipe is favorite
  bool isFavorite(String recipeId) {
    return _favBox?.containsKey(recipeId) ?? false;
  }

  /// Get all favorite recipe IDs
  List<String> getFavoriteIds() {
    return _favBox?.values.toList() ?? [];
  }

  /// Get all favorite recipes
  List<RecipeModel> getFavoriteRecipes() {
    final favoriteIds = getFavoriteIds();
    final List<RecipeModel> favorites = [];

    for (final id in favoriteIds) {
      final recipe = getCachedRecipe(id);
      if (recipe != null) {
        favorites.add(recipe.copyWith(isFavorite: true));
      }
    }

    return favorites;
  }

  /// Close all boxes
  Future<void> close() async {
    await _cacheBox?.close();
    await _favBox?.close();
  }
}
