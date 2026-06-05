import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '/app/controllers/attendance_controller.dart';

class AttendanceView extends StatelessWidget {
  AttendanceView({super.key});

  final AttendanceController controller = Get.put(AttendanceController());

  Widget mealCard(
    String title,
    IconData icon,
    VoidCallback onTap,
    Color color,
  ) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 28),
              ),

              const SizedBox(width: 20),

              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Spacer(),

              const Icon(Icons.arrow_forward_ios, size: 18),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mark Attendance"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xffFFF3E0), Color(0xffFFE0B2)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Select Meal",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 30),

              mealCard("Breakfast", Icons.free_breakfast, () {
                controller.markAttendance("Breakfast");
              }, Colors.orange),

              const SizedBox(height: 15),

              mealCard("Lunch", Icons.lunch_dining, () {
                controller.markAttendance("Lunch");
              }, Colors.green),

              const SizedBox(height: 15),

              mealCard("Dinner", Icons.dinner_dining, () {
                controller.markAttendance("Dinner");
              }, Colors.deepPurple),
            ],
          ),
        ),
      ),
    );
  }
}
