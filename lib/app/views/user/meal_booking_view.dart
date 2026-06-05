import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../controllers/meal_booking_controller.dart';

class MealBookingView extends StatelessWidget {
  MealBookingView({super.key});

  final MealBookingController controller = Get.put(MealBookingController());

  Widget mealCard(String title, IconData icon, RxBool value) {
    return Obx(
      () => GestureDetector(
        onTap: () {
          value.value = !value.value;
        },
        child: Container(
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.symmetric(vertical: 8),

          decoration: BoxDecoration(
            color: value.value ? Colors.green[200] : Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(blurRadius: 6, color: Colors.black.withOpacity(0.1)),
            ],
          ),

          child: Row(
            children: [
              Icon(icon, size: 35),

              const SizedBox(width: 20),

              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Spacer(),

              Icon(
                value.value ? Icons.check_circle : Icons.circle_outlined,
                color: value.value ? Colors.green : Colors.grey,
              ),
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
        title: const Text("Meal Booking"),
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

        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              /// Calendar Card
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(10),

                  child: Obx(
                    () => TableCalendar(
                      firstDay: DateTime.now(),
                      lastDay: DateTime(2030),
                      focusedDay: controller.selectedDate.value,

                      selectedDayPredicate: (day) {
                        return isSameDay(day, controller.selectedDate.value);
                      },

                      onDaySelected: (selectedDay, focusedDay) {
                        controller.selectedDate.value = selectedDay;
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// Countdown Banner
              Obx(
                () => Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(top: 15),

                  decoration: BoxDecoration(
                    color: controller.bookingEnabled.value
                        ? Colors.orange[200]
                        : Colors.red[300],
                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: Row(
                    children: [
                      const Icon(Icons.timer),

                      const SizedBox(width: 10),

                      Expanded(
                        child: Text(
                          controller.countdown.value,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              /// Meal Cards
              mealCard("Breakfast", Icons.free_breakfast, controller.breakfast),
              mealCard("Lunch", Icons.lunch_dining, controller.lunch),
              mealCard("Dinner", Icons.dinner_dining, controller.dinner),

              const SizedBox(height: 20),

              /// Submit Button
              Obx(
                () => SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.all(15),
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    onPressed: controller.bookingEnabled.value
                        ? () {
                            controller.bookMeal();
                          }
                        : null,

                    child: const Text(
                      "Book Meal",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              /// Preview
              Obx(() {
                return Card(
                  elevation: 4,

                  child: Padding(
                    padding: const EdgeInsets.all(15),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          "Booked Meals Preview",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        if (controller.breakfast.value)
                          const Text("• Breakfast"),

                        if (controller.lunch.value) const Text("• Lunch"),

                        if (controller.dinner.value) const Text("• Dinner"),
                      ],
                    ),
                  ),
                );
              }),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
