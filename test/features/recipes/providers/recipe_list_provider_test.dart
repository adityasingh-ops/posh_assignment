import 'package:flutter_test/flutter_test.dart';
import 'package:posh_assignment/features/recipes/providers/recipe_list_provider.dart';

void main() {
  group('RecipeListState', () {
    test('copyWith should create new instance with updated values', () {
      // Arrange
      final initialState = RecipeListState(
        recipes: const [],
        isLoading: false,
        viewMode: ViewMode.grid,
        sortOrder: SortOrder.aToZ,
      );

      // Act
      final newState = initialState.copyWith(
        isLoading: true,
        viewMode: ViewMode.list,
      );

      // Assert
      expect(newState.isLoading, true);
      expect(newState.viewMode, ViewMode.list);
      expect(newState.sortOrder, SortOrder.aToZ); // Unchanged
    });

    test('activeFilterCount should count correctly', () {
      // Arrange
      final state1 = RecipeListState();
      final state2 = RecipeListState(searchQuery: 'chicken');
      final state3 = RecipeListState(
        searchQuery: 'chicken',
        selectedCategory: 'Beef',
        selectedArea: 'American',
      );

      // Assert
      expect(state1.activeFilterCount, 0);
      expect(state2.activeFilterCount, 1);
      expect(state3.activeFilterCount, 3);
    });

    test('clearError should clear error message', () {
      // Arrange
      final state = RecipeListState(error: 'An error occurred');

      // Act
      final newState = state.copyWith(clearError: true);

      // Assert
      expect(newState.error, null);
    });

    test('clearCategory should clear selected category', () {
      // Arrange
      final state = RecipeListState(selectedCategory: 'Beef');

      // Act
      final newState = state.copyWith(clearCategory: true);

      // Assert
      expect(newState.selectedCategory, null);
    });

    test('clearArea should clear selected area', () {
      // Arrange
      final state = RecipeListState(selectedArea: 'American');

      // Act
      final newState = state.copyWith(clearArea: true);

      // Assert
      expect(newState.selectedArea, null);
    });
  });

  group('ViewMode', () {
    test('should have correct values', () {
      expect(ViewMode.values.length, 2);
      expect(ViewMode.values.contains(ViewMode.grid), true);
      expect(ViewMode.values.contains(ViewMode.list), true);
    });
  });

  group('SortOrder', () {
    test('should have correct values', () {
      expect(SortOrder.values.length, 2);
      expect(SortOrder.values.contains(SortOrder.aToZ), true);
      expect(SortOrder.values.contains(SortOrder.zToA), true);
    });
  });
}
