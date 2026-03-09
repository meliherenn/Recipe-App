import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../models/recipe_model.dart';
import '../../services/hive_service.dart';
import '../../widgets/recipe_card.dart';
import '../../widgets/empty_state.dart';
import '../recipe_detail/recipe_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Recipe> _favorites = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadFavorites();
  }

  void _loadFavorites() {
    setState(() {
      _favorites = HiveService.getFavorites();
    });
  }

  void _toggleFavorite(Recipe recipe) async {
    await HiveService.toggleFavorite(recipe);
    _loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Text('Favorites', style: AppTextStyles.h1),
            ),
            Expanded(
              child: _favorites.isEmpty
                  ? const EmptyState(
                      icon: Icons.favorite_border_rounded,
                      title: 'No favorites yet',
                      subtitle: 'Start exploring and save recipes you love!',
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: _favorites.length,
                      itemBuilder: (context, index) {
                        final recipe = _favorites[index];
                        recipe.isFavorite = true;
                        return RecipeCard(
                          recipe: recipe,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => RecipeDetailScreen(recipe: recipe),
                              ),
                            ).then((_) => _loadFavorites());
                          },
                          onFavoriteToggle: () => _toggleFavorite(recipe),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
