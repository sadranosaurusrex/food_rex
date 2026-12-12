class MealProgram {
  // food properties
  final int programId;
  final int foodId;
  final String foodName;
  // self properties
  final int selfId;
  final String selfName;
  // meal properties
  final int mealTypeId;
  final String mealTypeName;
  // details
  final String programDate;
  final int price;
  // status
  final bool reserved;
  final bool consumed;
  // reserve details
  final int? reserveId;
  final int? reserveCount;
  final int? remainCount;

  const MealProgram({
    required this.programId,
    required this.foodId,
    required this.foodName,
    required this.selfId,
    required this.selfName,
    required this.mealTypeId,
    required this.mealTypeName,
    required this.programDate,
    required this.price,
    required this.reserved,
    required this.consumed,
    this.reserveId,
    this.reserveCount,
    this.remainCount
  });

  factory MealProgram.fromJson(Map<String, dynamic> json) {
    return MealProgram(
      programId: (json['program_id'] as num?)?.toInt() ?? -1,
      foodId: (json['food_id'] as num?)?.toInt() ?? -1,
      foodName: json['food_name']?.toString() ?? '',
      selfId: (json['self_id'] as num?)?.toInt() ?? -1,
      selfName: json['self_name']?.toString() ?? '',
      mealTypeId: (json['meal_type_id'] as num?)?.toInt() ?? -1,
      mealTypeName: json['meal_type_name']?.toString() ?? '',
      programDate: json['program_date']?.toString() ?? '',
      price: (json['price'] as num?)?.toInt() ?? 0,
      reserved: json['reserved'] == 1 || json['reserved'] == true,
      consumed: json['consumed'] == 1 || json['consumed'] == true,
      reserveId: (json['reserve_id'] as num?)?.toInt(),
      reserveCount: (json['reserve_count'] as num?)?.toInt(),
      remainCount: (json['remain_count'] as num?)?.toInt()
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'program_id': programId,
      'food_id': foodId,
      'food_name': foodName,
      'self_id': selfId,
      'self_name': selfName,
      'meal_type_id': mealTypeId,
      'meal_type_name': mealTypeName,
      'program_date': programDate,
      'price': price,
      'reserved': reserved ? 1 : 0,
      'consumed': consumed ? 1 : 0,
      'reserve_id': reserveId,
      'reserve_count': reserveCount,
      'remain_count': remainCount,
    };
  }

  MealProgram copyWith({
    int? programId,
    int? foodId,
    String? foodName,
    int? selfId,
    String? selfName,
    int? mealTypeId,
    String? mealTypeName,
    String? programDate,
    int? price,
    bool? reserved,
    bool? consumed,
    int? reserveId,
    int? reserveCount,
    int? remainCount,
    bool clearReserveId = false,
  }) {
    return MealProgram(
      programId: programId ?? this.programId,
      foodId: foodId ?? this.foodId,
      foodName: foodName ?? this.foodName,
      selfId: selfId ?? this.selfId,
      selfName: selfName ?? this.selfName,
      mealTypeId: mealTypeId ?? this.mealTypeId,
      mealTypeName: mealTypeName ?? this.mealTypeName,
      programDate: programDate ?? this.programDate,
      price: price ?? this.price,
      reserved: reserved ?? this.reserved,
      consumed: consumed ?? this.consumed,
      reserveId: clearReserveId ? null : (reserveId ?? this.reserveId),
      reserveCount: reserveCount ?? this.reserveCount,
      remainCount: remainCount ?? this.remainCount,
    );
  }
}