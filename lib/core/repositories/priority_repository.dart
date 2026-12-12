import 'package:food_rex/core/models/priority_rule.dart';
import 'package:food_rex/core/repositories/repository.dart';

abstract class SelfPriorityRepository implements Repository<SelfPriority> {
  Future<void> saveSelfPriorities(List<SelfPriority> items);
}

abstract class FoodPriorityRepository implements Repository<FoodPriority> {
  Future<void> saveFoodPriorities(List<FoodPriority> items);
}
