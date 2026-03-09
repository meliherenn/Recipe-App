import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../data/dummy_recipes.dart';
import '../../models/recipe_model.dart';
import '../../services/hive_service.dart';
import '../../widgets/recipe_card.dart';
import '../../widgets/empty_state.dart';
import '../recipe_detail/recipe_detail_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String? _selectedCategory;

  List<Recipe> _getRecipesForCategory(String category) {
    return dummyRecipes
        .map((r) => r.copyWith(isFavorite: HiveService.isFavorite(r.id)))
        .where((r) => r.category == category)
        .toList();
  }

  void _toggleFavorite(Recipe recipe) async {
    await HiveService.toggleFavorite(recipe);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: _selectedCategory == null ? _buildCategoryGrid() : _buildCategoryRecipes(),
      ),
    );
  }

  Widget _buildCategoryGrid() {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Text('Categories', style: AppTextStyles.h1),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.3,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final cat = dummyCategories[index];
                final count = dummyRecipes.where((r) => r.category == cat['name']).length;
                return _CategoryTile(
                  name: cat['name'] as String,
                  icon: cat['icon'] as String,
                  count: count,
                  onTap: () => setState(() => _selectedCategory = cat['name'] as String),
                );
              },
              childCount: dummyCategories.length,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryRecipes() {
    final recipes = _getRecipesForCategory(_selectedCategory!);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 8, 20, 0),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_rounded),
                onPressed: () => setState(() => _selectedCategory = null),
              ),
              Text(_selectedCategory!, style: AppTextStyles.h2),
            ],
          ),
        ),
        Expanded(
          child: recipes.isEmpty
              ? const EmptyState(
                  icon: Icons.restaurant_menu_rounded,
                  title: 'No recipes yet',
                  subtitle: 'This category is still being curated',
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: recipes.length,
                  itemBuilder: (context, index) {
                    final recipe = recipes[index];
                    return RecipeCard(
                      recipe: recipe,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => RecipeDetailScreen(recipe: recipe)),
                        ).then((_) => setState(() {}));
                      },
                      onFavoriteToggle: () => _toggleFavorite(recipe),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  final String name;
  final String icon;
  final int count;
  final VoidCallback onTap;

  const _CategoryTile({
    required this.name,
    required this.icon,
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(icon, style: const TextStyle(fontSize: 36)),
            const SizedBox(height: 10),
            Text(name, style: AppTextStyles.h3.copyWith(fontSize: 16)),
            const SizedBox(height: 4),
            Text('$count recipes', style: AppTextStyles.bodySmall),
          ],
        ),
      ),
    );
  }
}
