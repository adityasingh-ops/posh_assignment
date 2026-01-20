import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:posh_assignment/features/recipes/data/models/recipe_model.dart';
import 'package:posh_assignment/features/recipes/presentation/widgets/recipe_card.dart';

void main() {
  group('RecipeGridCard', () {
    late RecipeModel testRecipe;

    setUp(() {
      testRecipe = RecipeModel(
        idMeal: '52772',
        strMeal: 'Teriyaki Chicken Casserole',
        strCategory: 'Chicken',
        strArea: 'Japanese',
        strMealThumb: 'https://www.themealdb.com/images/media/meals/wvpsxx1468256321.jpg',
        isFavorite: false,
      );
    });

    testWidgets('should display recipe name and category', (tester) async {
      // Arrange
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RecipeGridCard(
              recipe: testRecipe,
              onTap: () {},
            ),
          ),
        ),
      );

      // Assert
      expect(find.text('Teriyaki Chicken Casserole'), findsOneWidget);
      expect(find.text('Chicken'), findsOneWidget);
    });

    testWidgets('should call onTap when tapped', (tester) async {
      // Arrange
      var wasTapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RecipeGridCard(
              recipe: testRecipe,
              onTap: () => wasTapped = true,
            ),
          ),
        ),
      );

      // Act
      await tester.tap(find.byType(InkWell).first);\n      await tester.pump(const Duration(milliseconds: 100));

      // Assert
      expect(wasTapped, true);
    });

    testWidgets('should show favorite button when onFavoriteToggle provided',
        (tester) async {
      // Arrange
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RecipeGridCard(
              recipe: testRecipe,
              onTap: () {},
              onFavoriteToggle: () {},
            ),
          ),
        ),
      );

      // Assert
      expect(find.byIcon(Icons.favorite_border_rounded), findsOneWidget);
    });

    testWidgets('should show filled heart when recipe is favorite',
        (tester) async {
      // Arrange
      final favoriteRecipe = testRecipe.copyWith(isFavorite: true);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RecipeGridCard(
              recipe: favoriteRecipe,
              onTap: () {},
              onFavoriteToggle: () {},
            ),
          ),
        ),
      );

      // Assert
      expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);
    });
  });

  group('RecipeListCard', () {
    late RecipeModel testRecipe;

    setUp(() {
      testRecipe = RecipeModel(
        idMeal: '52772',
        strMeal: 'Teriyaki Chicken Casserole',
        strCategory: 'Chicken',
        strArea: 'Japanese',
        strMealThumb: 'https://www.themealdb.com/images/media/meals/wvpsxx1468256321.jpg',
        isFavorite: false,
      );
    });

    testWidgets('should display recipe information', (tester) async {
      // Arrange
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RecipeListCard(
              recipe: testRecipe,
              onTap: () {},
            ),
          ),
        ),
      );

      // Assert
      expect(find.text('Teriyaki Chicken Casserole'), findsOneWidget);
      expect(find.text('Chicken'), findsOneWidget);
      expect(find.text('Japanese'), findsOneWidget);
    });

    testWidgets('should call onTap when tapped', (tester) async {
      // Arrange
      var wasTapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RecipeListCard(
              recipe: testRecipe,
              onTap: () => wasTapped = true,
            ),
          ),
        ),
      );

      // Act
      await tester.tap(find.byType(InkWell).last);
      await tester.pump(const Duration(milliseconds: 100));

      // Assert
      expect(wasTapped, true);
    });
  });
}
