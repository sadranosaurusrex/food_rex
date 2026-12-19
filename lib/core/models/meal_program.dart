/// Minimal representation of a single Samad meal program item.
class MealProgram {
  // Food properties
  final int programId;
  final int foodId;
  final String foodNames;

  // Dining hall (self) properties
  final int selfId;
  final String selfName;

  // Meal slot properties
  final int mealTypeId;
  final String mealTypeName;

  // Schedule & pricing (price is in Rials from Samad)
  final String programDate;
  final int price;

  // Reservation & rule status
  final int selectedCount;
  final bool reserveRuleViolated;
  final bool cancelRuleViolated;
  final bool consumed;

  // Reservation ID when reserved (null if not reserved)
  final int? id;

  const MealProgram({
    required this.programId,
    required this.foodId,
    required this.foodNames,
    required this.selfId,
    required this.selfName,
    required this.mealTypeId,
    required this.mealTypeName,
    required this.programDate,
    required this.price,
    this.selectedCount = 0,
    this.reserveRuleViolated = false,
    this.cancelRuleViolated = false,
    this.consumed = false,
    this.id,
  });

  bool get isReserved {
    return selectedCount > 0;
  }

  int get priceInTomans {
    return price ~/ 10;
  }

  factory MealProgram.fromJson(Map<String, dynamic> json) {
    return MealProgram(
      programId: (json['programId'] as num?)?.toInt() ?? -1,
      foodId: (json['foodId'] as num?)?.toInt() ?? -1,
      foodNames: json['foodNames']?.toString() ?? '',
      selfId: (json['selfId'] as num?)?.toInt() ?? -1,
      selfName: json['selfName']?.toString() ?? '',
      mealTypeId: (json['mealTypeId'] as num?)?.toInt() ?? -1,
      mealTypeName: json['mealTypeName']?.toString() ?? '',
      programDate: json['programDate']?.toString() ?? '',
      price: (json['price'] as num?)?.toInt() ?? 0,
      selectedCount: (json['selectedCount'] as num?)?.toInt() ?? 0,
      reserveRuleViolated:
          json['reserveRuleViolated'] == true ||
          json['reserveRuleViolated'] == 1,
      cancelRuleViolated:
          json['cancelRuleViolated'] == true ||
          json['cancelRuleViolated'] == 1,
      consumed: json['consumed'] == true || json['consumed'] == 1,
      id: (json['id'] as num?)?.toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'programId': programId,
      'foodId': foodId,
      'foodNames': foodNames,
      'selfId': selfId,
      'selfName': selfName,
      'mealTypeId': mealTypeId,
      'mealTypeName': mealTypeName,
      'programDate': programDate,
      'price': price,
      'selectedCount': selectedCount,
      'reserveRuleViolated': reserveRuleViolated,
      'cancelRuleViolated': cancelRuleViolated,
      'consumed': consumed,
      'id': id,
    };
  }

  MealProgram copyWith({
    int? programId,
    int? foodId,
    String? foodNames,
    int? selfId,
    String? selfName,
    int? mealTypeId,
    String? mealTypeName,
    String? programDate,
    int? price,
    int? selectedCount,
    bool? reserveRuleViolated,
    bool? cancelRuleViolated,
    bool? consumed,
    int? id,
    bool clearId = false,
  }) {
    return MealProgram(
      programId: programId ?? this.programId,
      foodId: foodId ?? this.foodId,
      foodNames: foodNames ?? this.foodNames,
      selfId: selfId ?? this.selfId,
      selfName: selfName ?? this.selfName,
      mealTypeId: mealTypeId ?? this.mealTypeId,
      mealTypeName: mealTypeName ?? this.mealTypeName,
      programDate: programDate ?? this.programDate,
      price: price ?? this.price,
      selectedCount: selectedCount ?? this.selectedCount,
      reserveRuleViolated: reserveRuleViolated ?? this.reserveRuleViolated,
      cancelRuleViolated: cancelRuleViolated ?? this.cancelRuleViolated,
      consumed: consumed ?? this.consumed,
      id: clearId ? null : (id ?? this.id),
    );
  }
}
