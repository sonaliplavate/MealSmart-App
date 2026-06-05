import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/price_controller.dart';

class ChangePriceView extends StatelessWidget {
  ChangePriceView({super.key});

  final PriceController controller = Get.put(PriceController());

  final breakfast = TextEditingController();
  final lunch = TextEditingController();
  final dinner = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Change Meal Prices"),
        backgroundColor: Colors.orange,
        elevation: 0,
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
            children: [
              const SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),

                  boxShadow: [
                    BoxShadow(
                      blurRadius: 10,
                      color: Colors.black.withOpacity(0.1),
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    const Icon(
                      Icons.price_change,
                      size: 60,
                      color: Colors.orange,
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Update Meal Prices",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextField(
                      controller: breakfast,
                      keyboardType: TextInputType.number,

                      decoration: InputDecoration(
                        labelText: "Breakfast Price",
                        prefixIcon: const Icon(Icons.free_breakfast),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    TextField(
                      controller: lunch,
                      keyboardType: TextInputType.number,

                      decoration: InputDecoration(
                        labelText: "Lunch Price",
                        prefixIcon: const Icon(Icons.lunch_dining),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    TextField(
                      controller: dinner,
                      keyboardType: TextInputType.number,

                      decoration: InputDecoration(
                        labelText: "Dinner Price",
                        prefixIcon: const Icon(Icons.dinner_dining),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      height: 50,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        onPressed: () {
                          controller.updatePrice(
                            "breakfast",
                            int.parse(breakfast.text),
                          );

                          controller.updatePrice(
                            "lunch",
                            int.parse(lunch.text),
                          );

                          controller.updatePrice(
                            "dinner",
                            int.parse(dinner.text),
                          );
                        },

                        child: const Text(
                          "Update Prices",
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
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
