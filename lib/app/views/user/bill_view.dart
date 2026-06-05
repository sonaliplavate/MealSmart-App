import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mealsmart/app/controllers/bill_controller.dart';

class BillView extends StatelessWidget {
  final BillController controller = Get.put(BillController());

  BillView({super.key});

  Widget billCard(String title, int count, IconData icon, Color color) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: Text(
          "$count",
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    controller.calculateBill();

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Bill"),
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

        child: Obx(
          () => Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                billCard(
                  "Breakfast",
                  controller.breakfastCount.value,
                  Icons.free_breakfast,
                  Colors.orange,
                ),

                const SizedBox(height: 15),

                billCard(
                  "Lunch",
                  controller.lunchCount.value,
                  Icons.lunch_dining,
                  Colors.green,
                ),

                const SizedBox(height: 15),

                billCard(
                  "Dinner",
                  controller.dinnerCount.value,
                  Icons.dinner_dining,
                  Colors.deepPurple,
                ),

                const SizedBox(height: 30),

                Card(
                  elevation: 6,
                  color: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(20),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.receipt_long,
                          color: Colors.white,
                          size: 28,
                        ),

                        const SizedBox(width: 10),

                        Text(
                          "Total Bill: ₹${controller.totalBill.value}",
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
