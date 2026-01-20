import 'package:dio/dio.dart';
import 'package:posh_assignment/core/constants/api_constants.dart';
import 'package:posh_assignment/features/recipes/data/models/area_model.dart';
import 'package:posh_assignment/features/recipes/data/models/category_model.dart';
import 'package:posh_assignment/features/recipes/data/models/recipe_model.dart';

class MealDbApiService {
  final Dio _dio;

  MealDbApiService(this._dio);

  /// Search recipes by name
  Future<List<RecipeModel>> searchRecipes(String query) async {
    try {
      final response = await _dio.get(
        ApiConstants.searchByName,
        queryParameters: {ApiConstants.queryName: query},
      );

      if (response.data['meals'] == null) {
        return [];
      }

      return (response.data['meals'] as List)
          .map((meal) => RecipeModel.fromJson(meal))
          .toList();
    } catch (e) {
      throw Exception('Failed to search recipes: $e');
    }
  }

  /// Get recipe details by ID
  Future<RecipeModel?> getRecipeById(String id) async {
    try {
      final response = await _dio.get(
        ApiConstants.lookupById,
        queryParameters: {ApiConstants.queryId: id},
      );

      if (response.data['meals'] == null || response.data['meals'].isEmpty) {
        return null;
      }

      return RecipeModel.fromJson(response.data['meals'][0]);
    } catch (e) {
      throw Exception('Failed to get recipe details: $e');
    }
  }

  /// Filter recipes by category
  Future<List<RecipeModel>> filterByCategory(String category) async {
    try {
      final response = await _dio.get(
        ApiConstants.filterByCategory,
        queryParameters: {ApiConstants.queryCategory: category},
      );

      if (response.data['meals'] == null) {
        return [];
      }

      // This endpoint returns limited info, need to fetch full details
      return (response.data['meals'] as List)
          .map((meal) => RecipeModel.fromJson(meal))
          .toList();
    } catch (e) {
      throw Exception('Failed to filter by category: $e');
    }
  }

  /// Filter recipes by area/cuisine
  Future<List<RecipeModel>> filterByArea(String area) async {
    try {
      final response = await _dio.get(
        ApiConstants.filterByArea,
        queryParameters: {ApiConstants.queryArea: area},
      );

      if (response.data['meals'] == null) {
        return [];
      }

      // This endpoint returns limited info, need to fetch full details
      return (response.data['meals'] as List)
          .map((meal) => RecipeModel.fromJson(meal))
          .toList();
    } catch (e) {
      throw Exception('Failed to filter by area: $e');
    }
  }

  /// Get all categories
  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await _dio.get(ApiConstants.listCategories);

      if (response.data['categories'] == null) {
        return [];
      }

      return (response.data['categories'] as List)
          .map((category) => CategoryModel.fromJson(category))
          .toList();
    } catch (e) {
      throw Exception('Failed to get categories: $e');
    }
  }

  /// Get all areas
  Future<List<AreaModel>> getAreas() async {
    try {
      final response = await _dio.get(
        ApiConstants.listAreas,
        queryParameters: {ApiConstants.queryAreaList: 'list'},
      );

      if (response.data['meals'] == null) {
        return [];
      }

      return (response.data['meals'] as List)
          .map((area) => AreaModel.fromJson(area))
          .toList();
    } catch (e) {
      throw Exception('Failed to get areas: $e');
    }
  }
}
