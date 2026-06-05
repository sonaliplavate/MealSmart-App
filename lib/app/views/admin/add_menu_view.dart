import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/food_menu_controller.dart';

class AddMenuView extends StatelessWidget {
  AddMenuView({super.key});

  final FoodMenuController controller = Get.put(FoodMenuController());

  final breakfastController = TextEditingController();
  final lunchController = TextEditingController();
  final dinnerController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Menu"),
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
                      Icons.restaurant_menu,
                      size: 60,
                      color: Colors.orange,
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Add Today's Menu",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextField(
                      controller: breakfastController,

                      decoration: InputDecoration(
                        labelText: "Breakfast",
                        prefixIcon: const Icon(Icons.free_breakfast),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    TextField(
                      controller: lunchController,

                      decoration: InputDecoration(
                        labelText: "Lunch",
                        prefixIcon: const Icon(Icons.lunch_dining),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    TextField(
                      controller: dinnerController,

                      decoration: InputDecoration(
                        labelText: "Dinner",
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
                          if (breakfastController.text.isEmpty ||
                              lunchController.text.isEmpty ||
                              dinnerController.text.isEmpty) {
                            Get.snackbar("Error", "Fill all fields");
                            return;
                          }

                          controller.addMenu(
                            breakfastController.text,
                            lunchController.text,
                            dinnerController.text,
                          );
                        },

                        child: const Text(
                          "Save Menu",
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
