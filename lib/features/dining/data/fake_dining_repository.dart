import 'package:food_rex/core/models/meal_program.dart';
import 'package:food_rex/core/repositories/dining_repository.dart';

/// In-memory fake implementation for Phase 1 UI and state-management testing.
class FakeDiningRepository implements DiningRepository {
  final List<MealProgram> _meals = [
    const MealProgram(
      programId: 101,
      foodId: 10,
      foodNames: 'چلوکباب کوبیده',
      selfId: 8,
      selfName: 'رستوران آزاد (سالن لاله)',
      mealTypeId: 2,
      mealTypeName: 'ناهار',
      programDate: '2026-12-14',
      price: 950000,
    ),
    const MealProgram(
      programId: 102,
      foodId: 11,
      foodNames: 'قورمه‌سبزی',
      selfId: 1,
      selfName: 'مرکزی - سلف دانشجویان آقا',
      mealTypeId: 2,
      mealTypeName: 'ناهار',
      programDate: '2026-12-14',
      price: 350000,
      selectedCount: 1,
      id: 5001,
    ),
    const MealProgram(
      programId: 103,
      foodId: 12,
      foodNames: 'خوراک کرفس',
      selfId: 1,
      selfName: 'مرکزی - سلف دانشجویان آقا',
      mealTypeId: 2,
      mealTypeName: 'ناهار',
      programDate: '2026-12-15',
      price: 350000,
      reserveRuleViolated: true,
    ),
    const MealProgram(
      programId: 104,
      foodId: 13,
      foodNames: 'پیتزا مخلوط (کاله)',
      selfId: 8,
      selfName: 'رستوران آزاد (سالن لاله)',
      mealTypeId: 3,
      mealTypeName: 'شام',
      programDate: '2026-12-15',
      price: 950000,
    ),
  ];

  @override
  Future<List<MealProgram>> getAll() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return List<MealProgram>.unmodifiable(_meals);
  }

  @override
  Future<MealProgram> reserveMeal(int programId) async {
    return _updateReservation(programId, reserve: true);
  }

  @override
  Future<MealProgram> cancelMeal(int programId) async {
    return _updateReservation(programId, reserve: false);
  }

  Future<MealProgram> _updateReservation(
    int programId, {
    required bool reserve,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final index = _meals.indexWhere((meal) {
      return meal.programId == programId;
    });
    if (index == -1) {
      throw Exception('Meal not found');
    }

    final meal = _meals[index];
    if (reserve) {
      _meals[index] = meal.copyWith(
        selectedCount: 1,
        id: meal.programId + 5000,
      );
    } else {
      _meals[index] = meal.copyWith(
        selectedCount: 0,
        clearId: true,
      );
    }
    return _meals[index];
  }
}
