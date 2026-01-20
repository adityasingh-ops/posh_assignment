import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:posh_assignment/core/theme/app_theme.dart';
import 'package:posh_assignment/features/recipes/data/datasources/local_storage_service.dart';
import 'package:posh_assignment/features/recipes/presentation/pages/recipe_list_page.dart';
import 'package:posh_assignment/features/recipes/providers/recipe_providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize local storage
  final localStorageService = LocalStorageService();
  await localStorageService.init();
  
  runApp(
    ProviderScope(
      overrides: [
        localStorageServiceProvider.overrideWithValue(localStorageService),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe Finder',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const RecipeListPage(),
    );
  }
}
