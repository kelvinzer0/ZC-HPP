import 'package:equatable/equatable.dart';

import '../../../data/models/recipe_model.dart';
import '../../../domain/entities/recipe_entity.dart';

/// State for recipe
class RecipeState extends Equatable {
  final List<Recipe> recipes;
  final List<RecipeEntity> entities;
  final bool isLoading;
  final String? errorMessage;

  const RecipeState({
    required this.recipes,
    required this.entities,
    required this.isLoading,
    this.errorMessage,
  });

  factory RecipeState.initial() => RecipeState(
        recipes: [],
        entities: [],
        isLoading: true,
        errorMessage: null,
      );

  
  RecipeState copyWith({
    List<Recipe>? recipes,
    List<RecipeEntity>? entities,
    bool? isLoading,
    String? errorMessage,
  }) {
    return RecipeState(
      recipes: recipes ?? this.recipes,
      entities: entities ?? this.entities,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        recipes,
        entities,
        isLoading,
        errorMessage,
      ];
}
