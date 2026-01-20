import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:posh_assignment/core/constants/api_constants.dart';
import 'package:posh_assignment/features/recipes/data/datasources/local_storage_service.dart';
import 'package:posh_assignment/features/recipes/data/datasources/meal_db_api_service.dart';
import 'package:posh_assignment/features/recipes/data/repositories/recipe_repository.dart';

/// Dio provider
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(
    baseUrl: ApiConstants.baseUrl,
    connectTimeout: ApiConstants.connectionTimeout,
    receiveTimeout: ApiConstants.receiveTimeout,
  ));

  // Add interceptors for logging only in debug mode
  // Disable verbose logging to improve performance
  dio.interceptors.add(LogInterceptor(
    requestBody: false,
    responseBody: false,
    request: false,
    requestHeader: false,
    responseHeader: false,
    error: true, // Only log errors
  ));

  return dio;
});

/// Local storage service provider
final localStorageServiceProvider = Provider<LocalStorageService>((ref) {
  return LocalStorageService();
});

/// API service provider
final apiServiceProvider = Provider<MealDbApiService>((ref) {
  final dio = ref.watch(dioProvider);
  return MealDbApiService(dio);
});

/// Repository provider
final recipeRepositoryProvider = Provider<RecipeRepository>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  final localStorageService = ref.watch(localStorageServiceProvider);
  return RecipeRepository(apiService, localStorageService);
});
