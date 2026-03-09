import 'package:hive/hive.dart';

class Recipe {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String category;
  final int cookingTime; // in minutes
  final String difficulty;
  final double rating;
  final int servings;
  final List<String> ingredients;
  final List<String> steps;
  bool isFavorite;

  Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.category,
    required this.cookingTime,
    required this.difficulty,
    required this.rating,
    required this.servings,
    required this.ingredients,
    required this.steps,
    this.isFavorite = false,
  });

  Recipe copyWith({
    String? id,
    String? title,
    String? description,
    String? imageUrl,
    String? category,
    int? cookingTime,
    String? difficulty,
    double? rating,
    int? servings,
    List<String>? ingredients,
    List<String>? steps,
    bool? isFavorite,
  }) {
    return Recipe(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      cookingTime: cookingTime ?? this.cookingTime,
      difficulty: difficulty ?? this.difficulty,
      rating: rating ?? this.rating,
      servings: servings ?? this.servings,
      ingredients: ingredients ?? this.ingredients,
      steps: steps ?? this.steps,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

class RecipeAdapter extends TypeAdapter<Recipe> {
  @override
  final int typeId = 0;

  @override
  Recipe read(BinaryReader reader) {
    return Recipe(
      id: reader.readString(),
      title: reader.readString(),
      description: reader.readString(),
      imageUrl: reader.readString(),
      category: reader.readString(),
      cookingTime: reader.readInt(),
      difficulty: reader.readString(),
      rating: reader.readDouble(),
      servings: reader.readInt(),
      ingredients: reader.readList().cast<String>(),
      steps: reader.readList().cast<String>(),
      isFavorite: reader.readBool(),
    );
  }

  @override
  void write(BinaryWriter writer, Recipe obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.title);
    writer.writeString(obj.description);
    writer.writeString(obj.imageUrl);
    writer.writeString(obj.category);
    writer.writeInt(obj.cookingTime);
    writer.writeString(obj.difficulty);
    writer.writeDouble(obj.rating);
    writer.writeInt(obj.servings);
    writer.writeList(obj.ingredients);
    writer.writeList(obj.steps);
    writer.writeBool(obj.isFavorite);
  }
}
