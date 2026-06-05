import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class BillController extends GetxController {
  var breakfastCount = 0.obs;
  var lunchCount = 0.obs;
  var dinnerCount = 0.obs;

  var totalBill = 0.obs;

  int breakfastPrice = 40;
  int lunchPrice = 70;
  int dinnerPrice = 70;

  Future<void> calculateBill() async {
    String userId = FirebaseAuth.instance.currentUser!.uid;

    var attendance = await FirebaseFirestore.instance
        .collection("attendance")
        .where("userId", isEqualTo: userId)
        .get();

    int b = 0;
    int l = 0;
    int d = 0;

    for (var doc in attendance.docs) {
      String meal = doc['mealType'];

      if (meal == "Breakfast") {
        b++;
      }

      if (meal == "Lunch") {
        l++;
      }

      if (meal == "Dinner") {
        d++;
      }
    }

    breakfastCount.value = b;
    lunchCount.value = l;
    dinnerCount.value = d;

    totalBill.value =
        (b * breakfastPrice) + (l * lunchPrice) + (d * dinnerPrice);
  }
}
