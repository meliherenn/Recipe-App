import 'package:hive_flutter/hive_flutter.dart';
import '../models/recipe_model.dart';

class HiveService {
  static const String _favoritesBox = 'favoritesBox';
  static const String _settingsBox = 'settingsBox';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(RecipeAdapter());
    await Hive.openBox<Recipe>(_favoritesBox);
    await Hive.openBox(_settingsBox);
  }

  static Box<Recipe> get favoritesBox => Hive.box<Recipe>(_favoritesBox);
  static Box get settingsBox => Hive.box(_settingsBox);

  static List<Recipe> getFavorites() {
    return favoritesBox.values.toList();
  }

  static Future<void> toggleFavorite(Recipe recipe) async {
    if (favoritesBox.containsKey(recipe.id)) {
      recipe.isFavorite = false;
      await favoritesBox.delete(recipe.id);
    } else {
      recipe.isFavorite = true;
      await favoritesBox.put(recipe.id, recipe);
    }
  }

  static bool isFavorite(String id) {
    return favoritesBox.containsKey(id);
  }

  static Future<void> clearFavorites() async {
    await favoritesBox.clear();
  }
}
