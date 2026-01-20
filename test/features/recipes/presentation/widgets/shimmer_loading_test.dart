import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:posh_assignment/features/recipes/presentation/widgets/shimmer_loading.dart';

void main() {
  group('RecipeGridShimmer', () {
    testWidgets('should display shimmer grid items', (tester) async {
      // Arrange
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: RecipeGridShimmer(),
          ),
        ),
      );

      // Assert
      expect(find.byType(GridView), findsOneWidget);
      expect(find.byType(Card), findsNWidgets(4)); // 4 shimmer items
    });
  });

  group('RecipeListShimmer', () {
    testWidgets('should display shimmer list items', (tester) async {
      // Arrange
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: RecipeListShimmer(),
          ),
        ),
      );

      // Assert
      expect(find.byType(ListView), findsOneWidget);
      expect(find.byType(Card), findsNWidgets(5)); // 5 shimmer items
    });
  });
}
