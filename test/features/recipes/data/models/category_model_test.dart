import 'package:flutter_test/flutter_test.dart';
import 'package:posh_assignment/features/recipes/data/models/category_model.dart';

void main() {
  group('CategoryModel', () {
    test('fromJson should correctly parse JSON data', () {
      // Arrange
      final json = {
        'idCategory': '1',
        'strCategory': 'Beef',
        'strCategoryThumb': 'https://www.themealdb.com/images/category/beef.png',
        'strCategoryDescription': 'Beef is the culinary name...',
      };

      // Act
      final category = CategoryModel.fromJson(json);

      // Assert
      expect(category.idCategory, '1');
      expect(category.strCategory, 'Beef');
      expect(category.strCategoryThumb, 'https://www.themealdb.com/images/category/beef.png');
      expect(category.strCategoryDescription, 'Beef is the culinary name...');
    });

    test('toJson should correctly serialize to JSON', () {
      // Arrange
      final category = CategoryModel(
        idCategory: '1',
        strCategory: 'Beef',
        strCategoryThumb: 'https://www.themealdb.com/images/category/beef.png',
        strCategoryDescription: 'Beef is the culinary name...',
      );

      // Act
      final json = category.toJson();

      // Assert
      expect(json['idCategory'], '1');
      expect(json['strCategory'], 'Beef');
      expect(json['strCategoryThumb'], 'https://www.themealdb.com/images/category/beef.png');
      expect(json['strCategoryDescription'], 'Beef is the culinary name...');
    });

    test('equality should work correctly', () {
      // Arrange
      final category1 = CategoryModel(
        idCategory: '1',
        strCategory: 'Beef',
      );

      final category2 = CategoryModel(
        idCategory: '1',
        strCategory: 'Beef',
      );

      final category3 = CategoryModel(
        idCategory: '2',
        strCategory: 'Chicken',
      );

      // Assert
      expect(category1, equals(category2));
      expect(category1, isNot(equals(category3)));
    });
  });
}
