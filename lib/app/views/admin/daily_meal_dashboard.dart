import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/meal_count_controller.dart';

class DailyMealDashboard extends StatelessWidget {
  DailyMealDashboard({super.key});

  final MealCountController controller = Get.put(MealCountController());

  Widget mealCard(String title, int count, IconData icon, Color color) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(10),

      child: ListTile(
        leading: Icon(icon, size: 40, color: color),

        title: Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        trailing: Text(
          count.toString(),
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Meal Report"),
        backgroundColor: Colors.orange,
      ),

      body: Obx(() {
        return Column(
          children: [
            mealCard(
              "Breakfast",
              controller.breakfastCount.value,
              Icons.free_breakfast,
              Colors.orange,
            ),

            mealCard(
              "Lunch",
              controller.lunchCount.value,
              Icons.lunch_dining,
              Colors.green,
            ),

            mealCard(
              "Dinner",
              controller.dinnerCount.value,
              Icons.dinner_dining,
              Colors.red,
            ),
          ],
        );
      }),
    );
  }
}
