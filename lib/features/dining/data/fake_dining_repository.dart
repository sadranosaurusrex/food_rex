import 'package:food_rex/core/models/meal_program.dart';
import 'package:food_rex/core/repositories/dining_repository.dart';

class FakeDiningRepository implements DiningRepository {
  final List<MealProgram> _meals = [
    MealProgram(
        programId: 0,
        foodId: 0,
        foodName: 'کرفس',
        selfId: 0,
        selfName: 'سلف مرکزی',
        mealTypeId: 0,
        mealTypeName: 'ناهار آقایان',
        programDate: DateTime.now().toString(),
        price: 350000,
        reserved: false,
        consumed: false
    ),
    MealProgram(
        programId: 1,
        foodId: 0,
        foodName: 'کرفس',
        selfId: 0,
        selfName: 'سلف مرکزی',
        mealTypeId: 0,
        mealTypeName: 'ناهار بانوان',
        programDate: DateTime.now().toString(),
        price: 350000,
        reserved: false,
        consumed: false
    ),
    MealProgram(
        programId: 2,
        foodId: 1,
        foodName: 'کاهو',
        selfId: 1,
        selfName: 'سالن لاله',
        mealTypeId: 1,
        mealTypeName: 'ناهار بانوان',
        programDate: DateTime.now().toString(),
        price: 350000,
        reserved: false,
        consumed: false
    ),
    MealProgram(
        programId: 3,
        foodId: 1,
        foodName: 'کاهو',
        selfId: 1,
        selfName: 'سالن لاله',
        mealTypeId: 1,
        mealTypeName: 'ناهار آقایان',
        programDate: DateTime.now().toString(),
        price: 350000,
        reserved: false,
        consumed: false
    ),
  ];

  @override
  Future<List<MealProgram>> getAll() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return List<MealProgram>.unmodifiable(_meals);
  }

  @override
  Future<MealProgram> reserveMeal(int programId) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final index = _meals.indexWhere((meal) {
      return meal.programId == programId;
    });
    if (index != -1) {
      final meal = _meals[index];
      _meals[index] = meal.copyWith(
        reserved: true,
        reserveId: meal.programId + 1000,
        reserveCount: 1,
      );
      return _meals[index];
    }
    throw Exception('Meal not found');
  }

  @override
  Future<MealProgram> cancelMeal(int programId) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final index = _meals.indexWhere((meal) {
      return meal.programId == programId;
    });
    if (index != -1) {
      final meal = _meals[index];
      _meals[index] = meal.copyWith(
        reserved: false,
        clearReserveId: true,
        reserveCount: 0,
      );
      return _meals[index];
    }
    throw Exception('Meal not found');
  }
}
