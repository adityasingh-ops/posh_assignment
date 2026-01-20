import 'package:posh_assignment/features/recipes/data/datasources/local_storage_service.dart';
import 'package:posh_assignment/features/recipes/data/datasources/meal_db_api_service.dart';
import 'package:posh_assignment/features/recipes/data/models/area_model.dart';
import 'package:posh_assignment/features/recipes/data/models/category_model.dart';
import 'package:posh_assignment/features/recipes/data/models/recipe_model.dart';

class RecipeRepository {
  final MealDbApiService _apiService;
  final LocalStorageService _localStorageService;

  RecipeRepository(this._apiService, this._localStorageService);

  /// Search recipes by name
  Future<List<RecipeModel>> searchRecipes(String query) async {
    try {
      final recipes = await _apiService.searchRecipes(query);
      
      // Cache recipes
      for (final recipe in recipes) {
        await _localStorageService.cacheRecipe(recipe);
      }
      
      // Mark favorites
      return _markFavorites(recipes);
    } catch (e) {
      // Return cached recipes if API fails
      final cached = _localStorageService.getAllCachedRecipes();
      return _filterCachedRecipes(cached, query);
    }
  }

  /// Get recipe details by ID
  Future<RecipeModel?> getRecipeById(String id) async {
    try {
      final recipe = await _apiService.getRecipeById(id);
      
      if (recipe != null) {
        await _localStorageService.cacheRecipe(recipe);
        return _markFavorite(recipe);
      }
      
      return null;
    } catch (e) {
      // Return cached recipe if API fails
      final cached = _localStorageService.getCachedRecipe(id);
      return cached != null ? _markFavorite(cached) : null;
    }
  }

  /// Filter recipes by category
  Future<List<RecipeModel>> filterByCategory(String category) async {
    try {
      final recipes = await _apiService.filterByCategory(category);
      
      // Don't fetch details - too slow! Just use basic info and cache it
      for (final recipe in recipes) {
        // Check if we have cached detailed version
        final cached = _localStorageService.getCachedRecipe(recipe.idMeal);
        if (cached == null) {
          // Cache the basic info for now
          await _localStorageService.cacheRecipe(recipe);
        }
      }
      
      return _markFavorites(recipes);
    } catch (e) {
      final cached = _localStorageService.getAllCachedRecipes();
      return _filterByField(cached, (r) => r.strCategory?.toLowerCase() == category.toLowerCase());
    }
  }

  /// Filter recipes by area
  Future<List<RecipeModel>> filterByArea(String area) async {
    try {
      final recipes = await _apiService.filterByArea(area);
      
      // Don't fetch details - too slow! Just use basic info and cache it
      for (final recipe in recipes) {
        // Check if we have cached detailed version
        final cached = _localStorageService.getCachedRecipe(recipe.idMeal);
        if (cached == null) {
          // Cache the basic info for now
          await _localStorageService.cacheRecipe(recipe);
        }
      }
      
      return _markFavorites(recipes);
    } catch (e) {
      final cached = _localStorageService.getAllCachedRecipes();
      return _filterByField(cached, (r) => r.strArea?.toLowerCase() == area.toLowerCase());
    }
  }

  /// Get all categories
  Future<List<CategoryModel>> getCategories() async {
    return await _apiService.getCategories();
  }

  /// Get all areas
  Future<List<AreaModel>> getAreas() async {
    return await _apiService.getAreas();
  }

  /// Toggle favorite status
  Future<void> toggleFavorite(RecipeModel recipe) async {
    final isFavorite = _localStorageService.isFavorite(recipe.idMeal);
    
    if (isFavorite) {
      await _localStorageService.removeFavorite(recipe.idMeal);
    } else {
      await _localStorageService.addFavorite(recipe.idMeal);
      // Ensure recipe is cached
      await _localStorageService.cacheRecipe(recipe);
    }
  }

  /// Get all favorite recipes
  List<RecipeModel> getFavoriteRecipes() {
    return _localStorageService.getFavoriteRecipes();
  }

  /// Check if recipe is favorite
  bool isFavorite(String recipeId) {
    return _localStorageService.isFavorite(recipeId);
  }

  // Helper methods

  List<RecipeModel> _markFavorites(List<RecipeModel> recipes) {
    return recipes.map((recipe) => _markFavorite(recipe)).toList();
  }

  RecipeModel _markFavorite(RecipeModel recipe) {
    final isFavorite = _localStorageService.isFavorite(recipe.idMeal);
    return recipe.copyWith(isFavorite: isFavorite);
  }

  List<RecipeModel> _filterCachedRecipes(
    List<RecipeModel> recipes,
    String query,
  ) {
    final lowercaseQuery = query.toLowerCase();
    return recipes
        .where((recipe) =>
            recipe.strMeal.toLowerCase().contains(lowercaseQuery))
        .toList();
  }

  List<RecipeModel> _filterByField(
    List<RecipeModel> recipes,
    bool Function(RecipeModel) predicate,
  ) {
    return recipes.where(predicate).toList();
  }
}
