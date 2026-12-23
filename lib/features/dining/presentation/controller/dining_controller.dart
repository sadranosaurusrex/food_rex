import 'package:flutter/foundation.dart';
import 'package:food_rex/core/models/meal_program.dart';
import 'package:food_rex/core/repositories/dining_repository.dart';

class DiningController extends ChangeNotifier {
  final DiningRepository _repository;

  DiningController(this._repository);

  List<MealProgram> _meals = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<MealProgram> get meals {
    return List<MealProgram>.unmodifiable(_meals);
  }

  bool get isLoading {
    return _isLoading;
  }

  String? get errorMessage {
    return _errorMessage;
  }

  int get reserveCount {
    return _meals.where((meal) => meal.isReserved).length;
  }

  Future<void> loadMeals() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _meals = List.of(await _repository.getAll());
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleReserve(MealProgram meal) async {
    final updated = meal.isReserved
        ? await _repository.cancelMeal(meal.programId)
        : await _repository.reserveMeal(meal.programId);

    final index = _meals.indexWhere((item) {
      return item.programId == meal.programId;
    });
    if (index != -1) {
      _meals[index] = updated;
    }
    notifyListeners();
  }
}