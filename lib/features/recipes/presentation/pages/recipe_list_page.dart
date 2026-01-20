import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:posh_assignment/core/constants/app_colors.dart';
import 'package:posh_assignment/core/constants/app_strings.dart';
import 'package:posh_assignment/features/recipes/presentation/pages/favorites_page.dart';
import 'package:posh_assignment/features/recipes/presentation/pages/recipe_detail_page.dart';
import 'package:posh_assignment/features/recipes/presentation/widgets/recipe_card.dart';
import 'package:posh_assignment/features/recipes/presentation/widgets/shimmer_loading.dart';
import 'package:posh_assignment/features/recipes/providers/recipe_list_provider.dart';

class RecipeListPage extends ConsumerStatefulWidget {
  const RecipeListPage({super.key});

  @override
  ConsumerState<RecipeListPage> createState() => _RecipeListPageState();
}

class _RecipeListPageState extends ConsumerState<RecipeListPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(recipeListProvider);
    final controller = ref.read(recipeListProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.appName),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  AppColors.primary,
                  AppColors.primary.withOpacity(0.8),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.favorite_rounded, color: Colors.white),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FavoritesPage(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: [
            // Search bar with rounded design and gradient
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.cardBackground,
                    AppColors.cardBackground.withOpacity(0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.divider.withOpacity(0.5),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: InputDecoration(
                  hintText: AppStrings.searchRecipes,
                  hintStyle: TextStyle(color: AppColors.textHint),
                  prefixIcon: ShaderMask(
                    shaderCallback: (bounds) => LinearGradient(
                      colors: [AppColors.primary, AppColors.secondary],
                    ).createShader(bounds),
                    child: const Icon(Icons.search_rounded, color: Colors.white, size: 24),
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded, color: AppColors.textSecondary),
                          onPressed: () {
                            _searchController.clear();
                            controller.searchRecipes('');
                            FocusScope.of(context).unfocus();
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                ),
                onChanged: controller.searchRecipes,
                onTap: () {},
                onSubmitted: (_) => FocusScope.of(context).unfocus(),
              ),
            ),
          ),

          // Filter and Sort Bar - Zomato style
          Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                // Filter Button
                Expanded(
                  child: _buildFilterButton(
                    icon: Icons.filter_list,
                    label: state.activeFilterCount > 0
                        ? 'Filters (${state.activeFilterCount})'
                        : 'Filters',
                    isActive: state.activeFilterCount > 0,
                    onTap: () => _showFiltersBottomSheet(context),
                  ),
                ),
                const SizedBox(width: 12),
                // Sort Button
                Expanded(
                  child: _buildFilterButton(
                    icon: Icons.sort,
                    label: state.sortOrder == SortOrder.aToZ ? 'A-Z' : 'Z-A',
                    isActive: false,
                    onTap: () => _showSortBottomSheet(context, controller),
                  ),
                ),
                const SizedBox(width: 12),
                // View Toggle Button with glossy effect
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.cardBackground,
                        AppColors.cardBackground.withOpacity(0.7),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.divider.withOpacity(0.3),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: ShaderMask(
                      shaderCallback: (bounds) => LinearGradient(
                        colors: [AppColors.secondary, AppColors.primary],
                      ).createShader(bounds),
                      child: Icon(
                        state.viewMode == ViewMode.grid
                            ? Icons.view_list_rounded
                            : Icons.grid_view_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    onPressed: controller.toggleViewMode,
                    tooltip: state.viewMode == ViewMode.grid
                        ? AppStrings.listView
                        : AppStrings.gridView,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 4),

          // Active filters chips
          if (state.activeFilterCount > 0)
            Container(
              height: 46,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  if (state.selectedCategory != null)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Chip(
                        label: Text(state.selectedCategory!),
                        deleteIcon: const Icon(Icons.close, size: 16),
                        onDeleted: () => controller.setCategory(null),
                        backgroundColor: AppColors.primary.withOpacity(0.1),
                        side: BorderSide.none,
                      ),
                    ),
                  if (state.selectedArea != null)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Chip(
                        label: Text(state.selectedArea!),
                        deleteIcon: const Icon(Icons.close, size: 16),
                        onDeleted: () => controller.setArea(null),
                        backgroundColor: AppColors.secondary.withOpacity(0.1),
                        side: BorderSide.none,
                      ),
                    ),
                  if (state.activeFilterCount > 0)
                    TextButton.icon(
                      onPressed: () {
                        _searchController.clear();
                        controller.clearFilters();
                      },
                      icon: const Icon(Icons.clear_all, size: 16),
                      label: const Text('Clear All'),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.error,
                      ),
                    ),
                ],
              ),
            ),

          // Recipe list
          Expanded(
            child: _buildRecipeList(state, controller),
          ),
        ],
      ),
    ));
  }

  Widget _buildFilterButton({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          gradient: isActive
              ? LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.primary.withOpacity(0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : LinearGradient(
                  colors: [
                    AppColors.cardBackground,
                    AppColors.cardBackground.withOpacity(0.7),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive ? AppColors.primary.withOpacity(0.5) : AppColors.divider.withOpacity(0.3),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: isActive ? AppColors.primary.withOpacity(0.3) : Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ShaderMask(
              shaderCallback: (bounds) => isActive
                  ? const LinearGradient(
                      colors: [Colors.white, Colors.white70],
                    ).createShader(bounds)
                  : LinearGradient(
                      colors: [AppColors.textPrimary, AppColors.textSecondary],
                    ).createShader(bounds),
              child: Icon(
                icon,
                size: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isActive ? Colors.white : AppColors.textPrimary,
                  letterSpacing: 0.3,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecipeList(RecipeListState state, RecipeListController controller) {
    if (state.isLoading) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (state.viewMode == ViewMode.grid)
            const Expanded(child: RecipeGridShimmer())
          else
            const Expanded(child: RecipeListShimmer()),
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 12),
                Text(
                  'Loading delicious recipes...',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }

    if (state.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: AppColors.error),
            const SizedBox(height: 16),
            const Text(
              AppStrings.errorLoadingRecipes,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              state.error!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: controller.loadInitialRecipes,
              child: const Text(AppStrings.retry),
            ),
          ],
        ),
      );
    }

    if (state.recipes.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.restaurant, size: 64, color: AppColors.textHint),
            SizedBox(height: 16),
            Text(
              AppStrings.noRecipesFound,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      );
    }

    if (state.viewMode == ViewMode.grid) {
      return GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
        itemCount: state.recipes.length,
        itemBuilder: (context, index) {
          final recipe = state.recipes[index];
          return RecipeGridCard(
            recipe: recipe,
            onTap: () => _navigateToDetail(recipe.idMeal),
            onFavoriteToggle: () => _toggleFavorite(recipe),
          );
        },
      );
    } else {
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: state.recipes.length,
        itemBuilder: (context, index) {
          final recipe = state.recipes[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: RecipeListCard(
              recipe: recipe,
              onTap: () => _navigateToDetail(recipe.idMeal),
              onFavoriteToggle: () => _toggleFavorite(recipe),
            ),
          );
        },
      );
    }
  }

  void _navigateToDetail(String recipeId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecipeDetailPage(recipeId: recipeId),
      ),
    );
  }

  void _toggleFavorite(recipe) {
    ref.read(favoritesProvider.notifier).toggleFavorite(recipe);
    ref.read(recipeListProvider.notifier).loadInitialRecipes();
  }

  void _showFiltersBottomSheet(BuildContext context) {
    final state = ref.read(recipeListProvider);
    final controller = ref.read(recipeListProvider.notifier);
    final categoriesAsync = ref.read(categoriesProvider);
    final areasAsync = ref.read(areasProvider);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: const BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            // Handle bar
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.divider,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // Header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Filters',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (state.activeFilterCount > 0)
                    TextButton(
                      onPressed: () {
                        _searchController.clear();
                        controller.clearFilters();
                        Navigator.pop(context);
                      },
                      child: const Text('Clear All'),
                    ),
                ],
              ),
            ),
            const Divider(height: 1),
            // Content
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Categories
                  const Text(
                    'Category',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  categoriesAsync.when(
                    data: (categories) => Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: categories.map((category) {
                        final isSelected = state.selectedCategory == category.strCategory;
                        return FilterChip(
                          label: Text(category.strCategory),
                          selected: isSelected,
                          onSelected: (selected) {
                            controller.setCategory(
                              selected ? category.strCategory : null,
                            );
                          },
                          selectedColor: AppColors.primary.withOpacity(0.2),
                          checkmarkColor: AppColors.primary,
                        );
                      }).toList(),
                    ),
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (_, __) => const Text('Failed to load categories'),
                  ),
                  const SizedBox(height: 24),
                  // Areas
                  const Text(
                    'Cuisine',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  areasAsync.when(
                    data: (areas) => Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: areas.map((area) {
                        final isSelected = state.selectedArea == area.strArea;
                        return FilterChip(
                          label: Text(area.strArea),
                          selected: isSelected,
                          onSelected: (selected) {
                            controller.setArea(
                              selected ? area.strArea : null,
                            );
                          },
                          selectedColor: AppColors.secondary.withOpacity(0.2),
                          checkmarkColor: AppColors.secondary,
                        );
                      }).toList(),
                    ),
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (_, __) => const Text('Failed to load cuisines'),
                  ),
                ],
              ),
            ),
            // Apply button
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Apply Filters'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSortBottomSheet(BuildContext context, RecipeListController controller) {
    final state = ref.read(recipeListProvider);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.divider,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Sort By',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.sort_by_alpha),
              title: const Text('Name: A-Z'),
              trailing: state.sortOrder == SortOrder.aToZ
                  ? const Icon(Icons.check, color: AppColors.primary)
                  : null,
              onTap: () {
                controller.setSortOrder(SortOrder.aToZ);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.sort_by_alpha),
              title: const Text('Name: Z-A'),
              trailing: state.sortOrder == SortOrder.zToA
                  ? const Icon(Icons.check, color: AppColors.primary)
                  : null,
              onTap: () {
                controller.setSortOrder(SortOrder.zToA);
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
