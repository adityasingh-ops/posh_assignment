import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:posh_assignment/features/recipes/data/datasources/meal_db_api_service.dart';

import 'meal_db_api_service_test.mocks.dart';

@GenerateMocks([Dio])
void main() {
  late MealDbApiService apiService;
  late MockDio mockDio;

  setUp(() {
    mockDio = MockDio();
    apiService = MealDbApiService(mockDio);
  });

  group('MealDbApiService', () {
    test('searchRecipes should return list of recipes on success', () async {
      // Arrange
      final mockResponse = Response(
        data: {
          'meals': [
            {
              'idMeal': '52772',
              'strMeal': 'Teriyaki Chicken Casserole',
              'strMealThumb': 'https://example.com/image.jpg',
            }
          ]
        },
        statusCode: 200,
        requestOptions: RequestOptions(path: ''),
      );

      when(mockDio.get(any, queryParameters: anyNamed('queryParameters')))
          .thenAnswer((_) async => mockResponse);

      // Act
      final result = await apiService.searchRecipes('chicken');

      // Assert
      expect(result.length, 1);
      expect(result[0].strMeal, 'Teriyaki Chicken Casserole');
      verify(mockDio.get(any, queryParameters: anyNamed('queryParameters')))
          .called(1);
    });

    test('searchRecipes should return empty list when meals is null', () async {
      // Arrange
      final mockResponse = Response(
        data: {'meals': null},
        statusCode: 200,
        requestOptions: RequestOptions(path: ''),
      );

      when(mockDio.get(any, queryParameters: anyNamed('queryParameters')))
          .thenAnswer((_) async => mockResponse);

      // Act
      final result = await apiService.searchRecipes('nonexistent');

      // Assert
      expect(result, isEmpty);
    });

    test('getRecipeById should return recipe on success', () async {
      // Arrange
      final mockResponse = Response(
        data: {
          'meals': [
            {
              'idMeal': '52772',
              'strMeal': 'Teriyaki Chicken Casserole',
              'strMealThumb': 'https://example.com/image.jpg',
            }
          ]
        },
        statusCode: 200,
        requestOptions: RequestOptions(path: ''),
      );

      when(mockDio.get(any, queryParameters: anyNamed('queryParameters')))
          .thenAnswer((_) async => mockResponse);

      // Act
      final result = await apiService.getRecipeById('52772');

      // Assert
      expect(result, isNotNull);
      expect(result!.idMeal, '52772');
      verify(mockDio.get(any, queryParameters: anyNamed('queryParameters')))
          .called(1);
    });

    test('getRecipeById should return null when meals is empty', () async {
      // Arrange
      final mockResponse = Response(
        data: {'meals': []},
        statusCode: 200,
        requestOptions: RequestOptions(path: ''),
      );

      when(mockDio.get(any, queryParameters: anyNamed('queryParameters')))
          .thenAnswer((_) async => mockResponse);

      // Act
      final result = await apiService.getRecipeById('invalid');

      // Assert
      expect(result, isNull);
    });

    test('getCategories should return list of categories', () async {
      // Arrange
      final mockResponse = Response(
        data: {
          'categories': [
            {
              'idCategory': '1',
              'strCategory': 'Beef',
              'strCategoryThumb': 'https://example.com/beef.png',
              'strCategoryDescription': 'Beef description',
            }
          ]
        },
        statusCode: 200,
        requestOptions: RequestOptions(path: ''),
      );

      when(mockDio.get(any)).thenAnswer((_) async => mockResponse);

      // Act
      final result = await apiService.getCategories();

      // Assert
      expect(result.length, 1);
      expect(result[0].strCategory, 'Beef');
      verify(mockDio.get(any)).called(1);
    });

    test('getAreas should return list of areas', () async {
      // Arrange
      final mockResponse = Response(
        data: {
          'meals': [
            {'strArea': 'American'},
            {'strArea': 'British'},
          ]
        },
        statusCode: 200,
        requestOptions: RequestOptions(path: ''),
      );

      when(mockDio.get(any, queryParameters: anyNamed('queryParameters')))
          .thenAnswer((_) async => mockResponse);

      // Act
      final result = await apiService.getAreas();

      // Assert
      expect(result.length, 2);
      expect(result[0].strArea, 'American');
      expect(result[1].strArea, 'British');
    });

    test('searchRecipes should throw exception on error', () async {
      // Arrange
      when(mockDio.get(any, queryParameters: anyNamed('queryParameters')))
          .thenThrow(DioException(
        requestOptions: RequestOptions(path: ''),
        error: 'Network error',
      ));

      // Act & Assert
      expect(
        () => apiService.searchRecipes('chicken'),
        throwsException,
      );
    });
  });
}
