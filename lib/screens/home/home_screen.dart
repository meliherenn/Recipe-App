import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../data/dummy_recipes.dart';
import '../../models/recipe_model.dart';
import '../../services/hive_service.dart';
import '../../widgets/recipe_card.dart';
import '../../widgets/category_chip_list.dart';
import '../../widgets/section_header.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/filter_panel.dart';
import '../recipe_detail/recipe_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String? _selectedCategory;
  String? _selectedDifficulty;
  double _maxCookingTime = 120;

  List<Recipe> get _allRecipes {
    return dummyRecipes.map((r) {
      return r.copyWith(isFavorite: HiveService.isFavorite(r.id));
    }).toList();
  }

  List<Recipe> get _filteredRecipes {
    return _allRecipes.where((r) {
      final matchesSearch = _searchQuery.isEmpty ||
          r.title.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _selectedCategory == null || r.category == _selectedCategory;
      final matchesDifficulty = _selectedDifficulty == null || r.difficulty == _selectedDifficulty;
      final matchesTime = r.cookingTime <= _maxCookingTime;
      return matchesSearch && matchesCategory && matchesDifficulty && matchesTime;
    }).toList();
  }

  List<Recipe> get _featuredRecipes {
    final recipes = _allRecipes.where((r) => r.rating >= 4.8).toList();
    recipes.sort((a, b) => b.rating.compareTo(a.rating));
    return recipes.take(5).toList();
  }

  void _toggleFavorite(Recipe recipe) async {
    await HiveService.toggleFavorite(recipe);
    setState(() {});
  }

  void _openDetail(Recipe recipe) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => RecipeDetailScreen(recipe: recipe)),
    ).then((_) => setState(() {}));
  }

  void _showFilterPanel() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        String? tempCategory = _selectedCategory;
        String? tempDifficulty = _selectedDifficulty;
        double tempMaxTime = _maxCookingTime;

        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return FilterPanel(
              selectedCategory: tempCategory,
              selectedDifficulty: tempDifficulty,
              maxCookingTime: tempMaxTime,
              onCategoryChanged: (v) => setModalState(() => tempCategory = v),
              onDifficultyChanged: (v) => setModalState(() => tempDifficulty = v),
              onMaxTimeChanged: (v) => setModalState(() => tempMaxTime = v),
              onReset: () {
                setModalState(() {
                  tempCategory = null;
                  tempDifficulty = null;
                  tempMaxTime = 120;
                });
              },
            );
          },
        );
      },
    ).then((result) {
      if (result != null && result is Map<String, dynamic>) {
        setState(() {
          _selectedCategory = result['category'] as String?;
          _selectedDifficulty = result['difficulty'] as String?;
          _maxCookingTime = result['maxTime'] as double;
        });
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredRecipes;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Hello, Chef! 👋', style: AppTextStyles.bodyMedium),
                            const SizedBox(height: 4),
                            Text('What do you want to cook?', style: AppTextStyles.h2),
                          ],
                        ),
                        GestureDetector(
                          onTap: _showFilterPanel,
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.04),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(Icons.tune_rounded, color: AppColors.iconColor),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Container(
                      height: 52,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (v) => setState(() => _searchQuery = v),
                        style: AppTextStyles.bodyLarge,
                        decoration: InputDecoration(
                          hintText: 'Search recipes...',
                          hintStyle: AppTextStyles.bodyMedium,
                          prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
                          suffixIcon: _searchQuery.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.close, size: 20),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() => _searchQuery = '');
                                  },
                                )
                              : null,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            // Category Chips
            SliverToBoxAdapter(
              child: CategoryChipList(
                categories: dummyCategories,
                selectedCategory: _selectedCategory,
                onSelected: (cat) => setState(() => _selectedCategory = cat),
              ),
            ),
            // Featured Section
            if (_searchQuery.isEmpty && _selectedCategory == null) ...[
              const SliverToBoxAdapter(child: SizedBox(height: 20)),
              const SliverToBoxAdapter(
                child: SectionHeader(title: '🔥 Featured Recipes'),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 220,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: _featuredRecipes.length,
                    separatorBuilder: (context, index) => const SizedBox(width: 16),
                    itemBuilder: (context, index) {
                      final recipe = _featuredRecipes[index];
                      return _FeaturedRecipeCard(
                        recipe: recipe,
                        onTap: () => _openDetail(recipe),
                      );
                    },
                  ),
                ),
              ),
            ],
            // All / Filtered
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
            SliverToBoxAdapter(
              child: SectionHeader(
                title: _selectedCategory != null
                    ? '$_selectedCategory Recipes'
                    : _searchQuery.isNotEmpty
                        ? 'Search Results'
                        : '🍽️ All Recipes',
              ),
            ),
            if (filtered.isEmpty)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyState(
                  icon: Icons.search_off_rounded,
                  title: 'No recipes found',
                  subtitle: 'Try adjusting your search or filters',
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final recipe = filtered[index];
                      return RecipeCard(
                        recipe: recipe,
                        onTap: () => _openDetail(recipe),
                        onFavoriteToggle: () => _toggleFavorite(recipe),
                      );
                    },
                    childCount: filtered.length,
                  ),
                ),
              ),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),
    );
  }
}

class _FeaturedRecipeCard extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback onTap;

  const _FeaturedRecipeCard({required this.recipe, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 280,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Positioned.fill(
                child: CachedNetworkImage(
                  imageUrl: recipe.imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(color: Colors.grey[200]),
                  errorWidget: (context, url, err) => Container(color: Colors.grey[200]),
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.7),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 16,
                left: 16,
                right: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      recipe.title,
                      style: AppTextStyles.h3.copyWith(color: Colors.white),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.star, color: AppColors.star, size: 16),
                        const SizedBox(width: 4),
                        Text(recipe.rating.toString(),
                            style: AppTextStyles.bodySmall.copyWith(color: Colors.white)),
                        const SizedBox(width: 12),
                        const Icon(Icons.access_time, color: Colors.white70, size: 16),
                        const SizedBox(width: 4),
                        Text('${recipe.cookingTime} min',
                            style: AppTextStyles.bodySmall.copyWith(color: Colors.white)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
