import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mealsmart/app/views/admin/add_menu_view.dart';
import 'package:mealsmart/app/views/admin/booking_report.dart';
import 'package:mealsmart/app/views/admin/change_price_view.dart';
import 'package:mealsmart/app/views/admin/daily_meal_dashboard.dart';
import 'package:mealsmart/app/views/admin/edit_menu_view.dart';
import 'package:mealsmart/app/views/admin/view_feedback_view.dart';
import 'package:mealsmart/app/views/admin/view_users.dart';

import 'package:mealsmart/app/views/admin/admin_bill_report_view.dart';
import 'package:mealsmart/app/views/admin/admin_meal_report_view.dart';
import 'package:mealsmart/app/views/auth/login_view.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  Widget dashboardCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    required Color color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),

          boxShadow: [
            BoxShadow(
              blurRadius: 8,
              color: Colors.black.withOpacity(0.1),
              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 10),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        backgroundColor: Colors.orange,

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

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text(
                "Welcome Admin 👋",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,

                  children: [
                    dashboardCard(
                      icon: Icons.add_box,
                      title: "Add Menu",
                      color: Colors.orange,
                      onTap: () {
                        Get.to(() => AddMenuView());
                      },
                    ),

                    dashboardCard(
                      icon: Icons.edit,
                      title: "Edit Menu",
                      color: Colors.blue,
                      onTap: () {
                        Get.to(() => const EditMenuView());
                      },
                    ),

                    dashboardCard(
                      icon: Icons.fastfood,
                      title: "View Bookings",
                      color: Colors.green,
                      onTap: () {
                        Get.to(() => const BookingReport());
                      },
                    ),

                    dashboardCard(
                      icon: Icons.people,
                      title: "View Users",
                      color: Colors.deepPurple,
                      onTap: () {
                        Get.to(() => const ViewUsers());
                      },
                    ),

                    dashboardCard(
                      icon: Icons.price_change,
                      title: "Change Price",
                      color: Colors.red,
                      onTap: () {
                        Get.to(() => ChangePriceView());
                      },
                    ),

                    dashboardCard(
                      icon: Icons.bar_chart,
                      title: "Bill Report",
                      color: Colors.pink,
                      onTap: () {
                        Get.to(() => AdminBillReport());
                      },
                    ),
                    dashboardCard(
                      icon: Icons.analytics,
                      title: "Daily Meal Count",
                      color: Colors.green,
                      onTap: () {
                        Get.to(() => DailyMealDashboard());
                      },
                    ),

                    // NEW CARD ADDED
                    dashboardCard(
                      icon: Icons.feedback,
                      title: "View Feedback",
                      color: Colors.indigo,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ViewFeedbackView(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
