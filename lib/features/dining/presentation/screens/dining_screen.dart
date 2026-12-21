import 'package:flutter/material.dart';
import 'package:food_rex/features/dining/presentation/widgets/meal_card.dart';
import '../../../../core/models/meal_program.dart';

class DiningScreen extends StatelessWidget {
  final List<MealProgram> meals;

  const DiningScreen({super.key, required this.meals});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FoodRex')),
      body: ListView.builder(
        itemCount: meals.length,
        itemBuilder: (context, index) {
          return MealCard(meal: meals[index]);
        },
      ),
    );
  }
}