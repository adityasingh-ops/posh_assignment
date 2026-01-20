import 'package:flutter_test/flutter_test.dart';
import 'package:posh_assignment/features/recipes/data/models/recipe_model.dart';

void main() {
  group('RecipeModel', () {
    test('fromJson should correctly parse JSON data', () {
      // Arrange
      final json = {
        'idMeal': '52772',
        'strMeal': 'Teriyaki Chicken Casserole',
        'strCategory': 'Chicken',
        'strArea': 'Japanese',
        'strInstructions': 'Preheat oven...',
        'strMealThumb': 'https://www.themealdb.com/images/media/meals/wvpsxx1468256321.jpg',
        'strYoutube': 'https://www.youtube.com/watch?v=4aZr5hZXP_s',
        'strIngredient1': 'soy sauce',
        'strIngredient2': 'water',
        'strIngredient3': 'brown sugar',
        'strIngredient4': '',
        'strMeasure1': '3/4 cup',
        'strMeasure2': '1/2 cup',
        'strMeasure3': '1/4 cup',
        'strMeasure4': '',
      };

      // Act
      final recipe = RecipeModel.fromJson(json);

      // Assert
      expect(recipe.idMeal, '52772');
      expect(recipe.strMeal, 'Teriyaki Chicken Casserole');
      expect(recipe.strCategory, 'Chicken');
      expect(recipe.strArea, 'Japanese');
      expect(recipe.ingredients.length, 3);
      expect(recipe.ingredients[0], 'soy sauce');
      expect(recipe.measures[0], '3/4 cup');
    });

    test('toJson should correctly serialize to JSON', () {
      // Arrange
      final recipe = RecipeModel(
        idMeal: '52772',
        strMeal: 'Teriyaki Chicken Casserole',
        strCategory: 'Chicken',
        strArea: 'Japanese',
        strInstructions: 'Preheat oven...',
        strMealThumb: 'https://www.themealdb.com/images/media/meals/wvpsxx1468256321.jpg',
        strYoutube: 'https://www.youtube.com/watch?v=4aZr5hZXP_s',
        ingredients: ['soy sauce', 'water', 'brown sugar'],
        measures: ['3/4 cup', '1/2 cup', '1/4 cup'],
      );

      // Act
      final json = recipe.toJson();

      // Assert
      expect(json['idMeal'], '52772');
      expect(json['strMeal'], 'Teriyaki Chicken Casserole');
      expect(json['strIngredient1'], 'soy sauce');
      expect(json['strMeasure1'], '3/4 cup');
    });

    test('copyWith should create new instance with updated values', () {
      // Arrange
      final original = RecipeModel(
        idMeal: '52772',
        strMeal: 'Teriyaki Chicken Casserole',
        strMealThumb: 'https://example.com/image.jpg',
        isFavorite: false,
      );

      // Act
      final updated = original.copyWith(isFavorite: true);

      // Assert
      expect(updated.isFavorite, true);
      expect(updated.idMeal, original.idMeal);
      expect(original.isFavorite, false); // Original unchanged
    });

    test('fromJson should handle null ingredients correctly', () {
      // Arrange
      final json = {
        'idMeal': '52772',
        'strMeal': 'Test Recipe',
        'strMealThumb': 'https://example.com/image.jpg',
        'strIngredient1': 'salt',
        'strIngredient2': null,
        'strIngredient3': '',
        'strMeasure1': '1 tsp',
      };

      // Act
      final recipe = RecipeModel.fromJson(json);

      // Assert
      expect(recipe.ingredients.length, 1);
      expect(recipe.ingredients[0], 'salt');
    });

    test('equality should work correctly', () {
      // Arrange
      final recipe1 = RecipeModel(
        idMeal: '52772',
        strMeal: 'Test Recipe',
        strMealThumb: 'https://example.com/image.jpg',
      );

      final recipe2 = RecipeModel(
        idMeal: '52772',
        strMeal: 'Test Recipe',
        strMealThumb: 'https://example.com/image.jpg',
      );

      final recipe3 = RecipeModel(
        idMeal: '52773',
        strMeal: 'Different Recipe',
        strMealThumb: 'https://example.com/image2.jpg',
      );

      // Assert
      expect(recipe1, equals(recipe2));
      expect(recipe1, isNot(equals(recipe3)));
    });
  });
}
