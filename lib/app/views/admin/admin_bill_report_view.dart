import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mealsmart/app/controllers/admin_bill_controller.dart';

class AdminBillReport extends StatelessWidget {
  AdminBillReport({super.key});

  final BillController controller = Get.put(BillController());

  @override
  Widget build(BuildContext context) {
    controller.fetchBills();

    return Scaffold(
      appBar: AppBar(
        title: const Text("User Bill Report"),
        backgroundColor: Colors.orange,
      ),

      body: Obx(() {
        if (controller.userBills.isEmpty) {
          return const Center(child: Text("No Data"));
        }

        return ListView.builder(
          itemCount: controller.userBills.length,

          itemBuilder: (context, index) {
            var user = controller.userBills[index];

            return Card(
              margin: const EdgeInsets.all(10),
              elevation: 4,

              child: Padding(
                padding: const EdgeInsets.all(12),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      user['name'],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text("Breakfast: ${user['breakfast']}"),
                    Text("Lunch: ${user['lunch']}"),
                    Text("Dinner: ${user['dinner']}"),

                    const SizedBox(height: 5),

                    Text(
                      "Total Bill: ₹${user['total']}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        Text(
                          "Status: ${user['status']}",
                          style: TextStyle(
                            color: user['status'] == "Paid"
                                ? Colors.green
                                : Colors.red,
                          ),
                        ),

                        ElevatedButton(
                          onPressed: () {
                            controller.updatePayment(
                              user['id'],
                              user['status'] == "Paid" ? "Pending" : "Paid",
                            );
                          },

                          child: Text(
                            user['status'] == "Paid"
                                ? "Mark Pending"
                                : "Mark Paid",
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
