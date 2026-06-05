import 'dart:async';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/meal_booking_model.dart';

class MealBookingController extends GetxController {
  RxBool breakfast = false.obs;
  RxBool lunch = false.obs;
  RxBool dinner = false.obs;

  Rx<DateTime> selectedDate = DateTime.now().add(const Duration(days: 1)).obs;

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  /// ---------------- ADDED ----------------
  RxString countdown = "".obs;
  RxBool bookingEnabled = true.obs;
  Timer? timer;

  @override
  void onInit() {
    super.onInit();
    startCountdown();
  }

  void startCountdown() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      DateTime now = DateTime.now();

      DateTime deadline = DateTime(now.year, now.month, now.day, 21, 0);

      Duration diff = deadline.difference(now);

      if (diff.isNegative) {
        countdown.value = "Booking closed for tomorrow";
        bookingEnabled.value = false;
      } else {
        bookingEnabled.value = true;

        String hours = diff.inHours.toString().padLeft(2, '0');
        String minutes = (diff.inMinutes % 60).toString().padLeft(2, '0');
        String seconds = (diff.inSeconds % 60).toString().padLeft(2, '0');

        countdown.value = "Booking closes in $hours:$minutes:$seconds";
      }
    });
  }

  /// --------------------------------------

  /// Booking allowed check (before 9 PM)
  bool isBookingAllowed() {
    DateTime now = DateTime.now();

    /// 9 PM deadline
    DateTime deadline = DateTime(now.year, now.month, now.day, 21, 0);

    return now.isBefore(deadline);
  }

  Future<void> bookMeal() async {
    /// Added extra safety
    if (!bookingEnabled.value) {
      Get.snackbar("Booking Closed", "Tomorrow meal booking closes at 9 PM");
      return;
    }

    /// Check booking time
    if (!isBookingAllowed()) {
      Get.snackbar("Booking Closed", "Tomorrow meal booking closes at 9 PM");
      return;
    }

    String uid = FirebaseAuth.instance.currentUser!.uid;

    /// Create booking model
    MealBookingModel booking = MealBookingModel(
      userId: uid,
      date: selectedDate.value.toString(),
      breakfast: breakfast.value,
      lunch: lunch.value,
      dinner: dinner.value,
    );

    /// Save to Firestore
    await firestore.collection("meal_bookings").add(booking.toMap());

    Get.snackbar("Success", "Meal booked successfully");

    /// Reset selections
    breakfast.value = false;
    lunch.value = false;
    dinner.value = false;
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }
}
