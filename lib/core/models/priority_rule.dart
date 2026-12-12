// SelfPriority class represents the priority of a self activity in the meal program. It contains information about the self-care activity's ID, name, rank, and whether it is enabled or not.
class SelfPriority {
  final int selfId;
  final String selfName;
  final int rank;
  final bool enabled;

  const SelfPriority({
    required this.selfId,
    required this.selfName,
    required this.rank,
    required this.enabled,
  });

  factory SelfPriority.fromJson(Map<String, dynamic> json) {
    return SelfPriority(
      selfId: (json['self_id'] as num?)?.toInt() ?? -1,
      selfName: json['self_name']?.toString() ?? '',
      rank: (json['rank'] as num?)?.toInt() ?? -1,
      enabled: json['enabled'] == 1 || json['enabled'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'self_id': selfId,
      'self_name': selfName,
      'rank': rank,
      'enabled': enabled,
    };
  }

  SelfPriority copyWith({
    int? selfId,
    String? selfName,
    int? rank,
    bool? enabled,
  }) {
    return SelfPriority(
      selfId: selfId ?? this.selfId,
      selfName: selfName ?? this.selfName,
      rank: rank ?? this.rank,
      enabled: enabled ?? this.enabled,
    );
  }
}

// FoodPriority class represents the priority of a food item in the meal program. It contains information about the food name, its star rating, rank, and whether it is enabled or not.
class FoodPriority {
  final String foodName;
  final int stars;
  final int rank;
  final bool enabled;

  const FoodPriority({
    required this.foodName,
    required this.stars,
    required this.rank,
    required this.enabled,
  });

  factory FoodPriority.fromJson(Map<String, dynamic> json) {
    return FoodPriority(
      foodName: json['food_name']?.toString() ?? '',
      stars: (json['stars'] as num?)?.toInt() ?? 2,
      rank: (json['rank'] as num?)?.toInt() ?? -1,
      enabled: json['enabled'] == 1 || json['enabled'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'food_name': foodName,
      'stars': stars,
      'rank': rank,
      'enabled': enabled,
    };
  }

  FoodPriority copyWith({
    String? foodName,
    int? stars,
    int? rank,
    bool? enabled,
  }) {
    return FoodPriority(
      foodName: foodName ?? this.foodName,
      stars: stars ?? this.stars,
      rank: rank ?? this.rank,
      enabled: enabled ?? this.enabled,
    );
  }
}
