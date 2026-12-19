/// Represents the user's priority ranking for a dining hall (self).
class SelfPriority {
  final int selfId;
  final String selfName;
  final int rank;
  final bool enabled;

  const SelfPriority({
    required this.selfId,
    required this.selfName,
    required this.rank,
    this.enabled = true,
  });

  factory SelfPriority.fromJson(Map<String, dynamic> json) {
    return SelfPriority(
      selfId: (json['selfId'] as num?)?.toInt() ?? -1,
      selfName: json['selfName']?.toString() ?? '',
      rank: (json['rank'] as num?)?.toInt() ?? -1,
      enabled: json['enabled'] == true || json['enabled'] == 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'selfId': selfId,
      'selfName': selfName,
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

/// Represents the user's star rating and order inside that tier for a food item.
class FoodPriority {
  final String foodName;
  final int stars;
  final int rank;
  final bool enabled;

  const FoodPriority({
    required this.foodName,
    this.stars = 2,
    required this.rank,
    this.enabled = true,
  });

  factory FoodPriority.fromJson(Map<String, dynamic> json) {
    return FoodPriority(
      foodName: json['foodName']?.toString() ?? '',
      stars: (json['stars'] as num?)?.toInt() ?? 2,
      rank: (json['rank'] as num?)?.toInt() ?? -1,
      enabled: json['enabled'] == true || json['enabled'] == 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'foodName': foodName,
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
