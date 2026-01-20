import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:posh_assignment/features/recipes/data/models/area_model.dart';
import 'package:posh_assignment/features/recipes/data/models/category_model.dart';
import 'package:posh_assignment/features/recipes/data/models/recipe_model.dart';
import 'package:posh_assignment/features/recipes/data/repositories/recipe_repository.dart';
import 'package:posh_assignment/features/recipes/providers/recipe_providers.dart';

/// View mode enum
enum ViewMode { grid, list }

/// Sort order enum
enum SortOrder { aToZ, zToA }

/// Recipe list state
class RecipeListState {
  final List<RecipeModel> recipes;
  final bool isLoading;
  final String? error;
  final ViewMode viewMode;
  final SortOrder sortOrder;
  final String searchQuery;
  final String? selectedCategory;
  final String? selectedArea;

  RecipeListState({
    this.recipes = const [],
    this.isLoading = false,
    this.error,
    this.viewMode = ViewMode.grid,
    this.sortOrder = SortOrder.aToZ,
    this.searchQuery = '',
    this.selectedCategory,
    this.selectedArea,
  });

  RecipeListState copyWith({
    List<RecipeModel>? recipes,
    bool? isLoading,
    String? error,
    ViewMode? viewMode,
    SortOrder? sortOrder,
    String? searchQuery,
    String? selectedCategory,
    String? selectedArea,
    bool clearError = false,
    bool clearCategory = false,
    bool clearArea = false,
  }) {
    return RecipeListState(
      recipes: recipes ?? this.recipes,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      viewMode: viewMode ?? this.viewMode,
      sortOrder: sortOrder ?? this.sortOrder,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: clearCategory ? null : (selectedCategory ?? this.selectedCategory),
      selectedArea: clearArea ? null : (selectedArea ?? this.selectedArea),
    );
  }

  int get activeFilterCount {
    int count = 0;
    if (searchQuery.isNotEmpty) count++;
    if (selectedCategory != null) count++;
    if (selectedArea != null) count++;
    return count;
  }
}

/// Recipe list controller
class RecipeListController extends StateNotifier<RecipeListState> {
  final RecipeRepository _repository;
  Timer? _debounceTimer;

  RecipeListController(this._repository) : super(RecipeListState()) {
    loadInitialRecipes();
  }

  /// Load initial recipes
  Future<void> loadInitialRecipes() async {
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      // Load some default recipes (chicken as default)
      final recipes = await _repository.searchRecipes('chicken');
      state = state.copyWith(
        recipes: _sortRecipes(recipes),
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
    }
  }

  /// Search recipes with debounce
  void searchRecipes(String query) {
    state = state.copyWith(searchQuery: query);

    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      _performSearch();
    });
  }

  /// Perform the actual search
  Future<void> _performSearch() async {
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      List<RecipeModel> recipes;

      if (state.searchQuery.isEmpty && 
          state.selectedCategory == null && 
          state.selectedArea == null) {
        recipes = await _repository.searchRecipes('chicken');
      } else {
        recipes = await _getFilteredRecipes();
      }

      state = state.copyWith(
        recipes: _sortRecipes(recipes),
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
    }
  }

  /// Get filtered recipes based on current filters
  Future<List<RecipeModel>> _getFilteredRecipes() async {
    List<RecipeModel> recipes = [];

    // Start with search or default category/area
    if (state.searchQuery.isNotEmpty) {
      // If there's a search query, search first
      recipes = await _repository.searchRecipes(state.searchQuery);
      
      // Then apply category filter locally if selected
      if (state.selectedCategory != null) {
        recipes = recipes
            .where((r) => r.strCategory?.toLowerCase() == state.selectedCategory!.toLowerCase())
            .toList();
      }
      
      // Then apply area filter locally if selected
      if (state.selectedArea != null) {
        recipes = recipes
            .where((r) => r.strArea?.toLowerCase() == state.selectedArea!.toLowerCase())
            .toList();
      }
    } else if (state.selectedCategory != null && state.selectedArea != null) {
      // Both category and area selected - fetch by category first, then filter by area
      recipes = await _repository.filterByCategory(state.selectedCategory!);
      recipes = recipes
          .where((r) => r.strArea?.toLowerCase() == state.selectedArea!.toLowerCase())
          .toList();
    } else if (state.selectedCategory != null) {
      // Only category selected
      recipes = await _repository.filterByCategory(state.selectedCategory!);
    } else if (state.selectedArea != null) {
      // Only area selected
      recipes = await _repository.filterByArea(state.selectedArea!);
    }

    return recipes;
  }

  /// Set category filter
  void setCategory(String? category) {
    state = state.copyWith(
      selectedCategory: category,
      clearCategory: category == null,
    );
    _performSearch();
  }

  /// Set area filter
  void setArea(String? area) {
    state = state.copyWith(
      selectedArea: area,
      clearArea: area == null,
    );
    _performSearch();
  }

  /// Clear all filters
  void clearFilters() {
    state = state.copyWith(
      searchQuery: '',
      clearCategory: true,
      clearArea: true,
    );
    loadInitialRecipes();
  }

  /// Toggle view mode
  void toggleViewMode() {
    state = state.copyWith(
      viewMode: state.viewMode == ViewMode.grid ? ViewMode.list : ViewMode.grid,
    );
  }

  /// Set sort order
  void setSortOrder(SortOrder order) {
    state = state.copyWith(
      sortOrder: order,
      recipes: _sortRecipes(state.recipes),
    );
  }

  /// Sort recipes
  List<RecipeModel> _sortRecipes(List<RecipeModel> recipes) {
    final sorted = List<RecipeModel>.from(recipes);
    
    if (state.sortOrder == SortOrder.aToZ) {
      sorted.sort((a, b) => a.strMeal.compareTo(b.strMeal));
    } else {
      sorted.sort((a, b) => b.strMeal.compareTo(a.strMeal));
    }
    
    return sorted;
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}

/// Recipe list provider
final recipeListProvider =
    StateNotifierProvider<RecipeListController, RecipeListState>((ref) {
  final repository = ref.watch(recipeRepositoryProvider);
  return RecipeListController(repository);
});

/// Categories provider
final categoriesProvider = FutureProvider<List<CategoryModel>>((ref) async {
  final repository = ref.watch(recipeRepositoryProvider);
  return await repository.getCategories();
});

/// Areas provider
final areasProvider = FutureProvider<List<AreaModel>>((ref) async {
  final repository = ref.watch(recipeRepositoryProvider);
  return await repository.getAreas();
});

/// Recipe detail provider
final recipeDetailProvider =
    FutureProvider.family<RecipeModel?, String>((ref, id) async {
  final repository = ref.watch(recipeRepositoryProvider);
  return await repository.getRecipeById(id);
});

/// Favorites provider
final favoritesProvider = StateNotifierProvider<FavoritesController, List<RecipeModel>>((ref) {
  final repository = ref.watch(recipeRepositoryProvider);
  return FavoritesController(repository);
});

/// Favorites controller
class FavoritesController extends StateNotifier<List<RecipeModel>> {
  final RecipeRepository _repository;

  FavoritesController(this._repository) : super([]) {
    loadFavorites();
  }

  void loadFavorites() {
    state = _repository.getFavoriteRecipes();
  }

  Future<void> toggleFavorite(RecipeModel recipe) async {
    await _repository.toggleFavorite(recipe);
    loadFavorites();
  }

  bool isFavorite(String recipeId) {
    return _repository.isFavorite(recipeId);
  }
}
