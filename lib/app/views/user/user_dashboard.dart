import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mealsmart/app/views/auth/login_view.dart';
import 'package:mealsmart/app/views/user/attendance_view.dart';
import 'package:mealsmart/app/views/user/feedback_view.dart';
import 'package:mealsmart/app/views/user/bill_view.dart';
import 'package:mealsmart/app/views/user/attendance_history_view.dart';
import 'package:mealsmart/app/views/user/meal_booking_view.dart';
import 'menu_view.dart';

class UserDashboard extends StatelessWidget {
  const UserDashboard({super.key});

  Widget dashboardCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),

          boxShadow: [
            BoxShadow(
              blurRadius: 10,
              color: Colors.black.withOpacity(0.08),
              offset: const Offset(0, 5),
            ),
          ],
        ),

        child: Column(
          children: [
            Icon(icon, size: 45, color: color),

            const SizedBox(height: 10),

            Text(
              title,
              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            Text(subtitle, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MealSmart Dashboard"),
        backgroundColor: Colors.orange,
        elevation: 0,

        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Get.offAll(() => LoginView());
            },
          ),
        ],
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

          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 10),

                // MENU
                dashboardCard(
                  icon: Icons.restaurant_menu,
                  title: "Today's Menu",
                  subtitle: "Tap to view today's meals",
                  color: Colors.orange,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const MenuView()),
                    );
                  },
                ),

                const SizedBox(height: 20),

                // BOOK MEAL
                dashboardCard(
                  icon: Icons.fastfood,
                  title: "Book Tomorrow Meal",
                  subtitle: "Book meals for tomorrow",
                  color: Colors.teal,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MealBookingView(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 20),

                // BILL
                dashboardCard(
                  icon: Icons.receipt_long,
                  title: "View Bill",
                  subtitle: "Check your mess bill",
                  color: Colors.deepOrange,
                  onTap: () {
                    Get.to(() => BillView());
                  },
                ),

                const SizedBox(height: 20),

                // ATTENDANCE
                dashboardCard(
                  icon: Icons.fact_check,
                  title: "View Attendance",
                  subtitle: "Mark and view attendance",
                  color: Colors.blue,
                  onTap: () {
                    Get.to(() => AttendanceView());
                  },
                ),

                const SizedBox(height: 20),

                // ATTENDANCE HISTORY
                dashboardCard(
                  icon: Icons.history,
                  title: "Attendance History",
                  subtitle: "See previous attendance",
                  color: Colors.purple,
                  onTap: () {
                    Get.to(() => const AttendanceHistoryView());
                  },
                ),

                const SizedBox(height: 20),

                // FEEDBACK
                dashboardCard(
                  icon: Icons.feedback,
                  title: "Feedback",
                  subtitle: "Give rating & feedback",
                  color: Colors.indigo,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FeedbackView(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
