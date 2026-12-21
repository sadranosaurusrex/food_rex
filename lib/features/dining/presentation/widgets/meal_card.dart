
import 'package:flutter/material.dart';
import 'package:food_rex/core/models/meal_program.dart';

class MealCard extends StatelessWidget {
  final MealProgram meal;
  final VoidCallback? onToggleReserve;

  const MealCard({super.key, required this.meal, this.onToggleReserve});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(meal.foodNames),
        subtitle: Text('${meal.selfName}, ${meal.mealTypeName}'),
        trailing: ElevatedButton(
          onPressed: meal.reserveRuleViolated ? null : onToggleReserve,
          child: Text(meal.reserveRuleViolated ? 'Closed' : (meal.isReserved? 'Cancel' : 'Reserve')),
        )
      )
    );
  }
}