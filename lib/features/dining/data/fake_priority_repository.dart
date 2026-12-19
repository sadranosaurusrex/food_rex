import '../../../core/models/priority_rule.dart';
import '../../../core/repositories/priority_repository.dart';

class FakeSelfPriorityRepository implements SelfPriorityRepository {
  final _items = [
              const SelfPriority(selfId: 8, selfName: 'سالن لاله', rank: 0),
              const SelfPriority(selfId: 1, selfName: 'سلف مرکزی', rank: -1),
           ];

  @override
  Future<List<SelfPriority>> getAll() async {
    return _items;
  }

  @override
  Future<void> saveSelfPriorities(List<SelfPriority> priorities) async {
    _items.clear();
    _items.addAll(priorities);
    return Future.value();
  }

}

class FakeFoodPriorityRepository implements FoodPriorityRepository {
  final _items = [
        const FoodPriority(foodName: 'کباب کوبیده', stars: 3, rank: 0),
        const FoodPriority(foodName: 'جوجه کباب', stars: 2, rank: 1),
        const FoodPriority(foodName: 'خورشت قیمه', stars: 5, rank: 2),
      ];

  @override
  Future<List<FoodPriority>> getAll() async {
    return _items;
  }

  @override
  Future<void> saveFoodPriorities(List<FoodPriority> items) {
    _items.clear();
    _items.addAll(items);
    return Future.value();
  }
}