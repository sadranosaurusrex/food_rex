import 'package:food_rex/core/models/meal_program.dart';
import 'package:food_rex/core/repositories/repository.dart';

/// Contract for fetching weekly dining programs and toggling meal reservations.
abstract class DiningRepository implements Repository<MealProgram> {
  Future<MealProgram> reserveMeal(int programId);

  Future<MealProgram> cancelMeal(int programId);
}
