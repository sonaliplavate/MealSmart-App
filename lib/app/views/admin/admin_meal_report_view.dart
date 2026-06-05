import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mealsmart/app/controllers/admin_meal_controller.dart';

class AdminMealReportView extends StatelessWidget {
  AdminMealReportView({super.key});

  final AdminMealController controller = Get.put(AdminMealController());

  @override
  Widget build(BuildContext context) {
    controller.fetchMealCount();

    return Scaffold(
      appBar: AppBar(title: const Text("Tomorrow Meal Report")),

      body: Center(
        child: Obx(
          () => Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Text(
                "Breakfast : ${controller.breakfastCount.value}",
                style: const TextStyle(fontSize: 20),
              ),

              Text(
                "Lunch : ${controller.lunchCount.value}",
                style: const TextStyle(fontSize: 20),
              ),

              Text(
                "Dinner : ${controller.dinnerCount.value}",
                style: const TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
