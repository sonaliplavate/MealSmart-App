import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MealCountController extends GetxController {
  RxInt breakfastCount = 0.obs;
  RxInt lunchCount = 0.obs;
  RxInt dinnerCount = 0.obs;

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> loadTodayMeals() async {
    QuerySnapshot snapshot = await firestore.collection("meal_bookings").get();

    int breakfast = 0;
    int lunch = 0;
    int dinner = 0;

    for (var doc in snapshot.docs) {
      if (doc['breakfast'] == true) breakfast++;
      if (doc['lunch'] == true) lunch++;
      if (doc['dinner'] == true) dinner++;
    }

    breakfastCount.value = breakfast;
    lunchCount.value = lunch;
    dinnerCount.value = dinner;
  }

  @override
  void onInit() {
    loadTodayMeals();
    super.onInit();
  }
}
