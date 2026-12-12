import '../models/meal_program.dart';
import 'repository.dart';

abstract class DiningRepository implements Repository<MealProgram> {
  Future<MealProgram> cancelMeal(int programId);
  Future<MealProgram> reserveMeal(int programId);
}
