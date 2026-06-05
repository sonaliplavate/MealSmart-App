import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminMealController extends GetxController {
  var breakfastCount = 0.obs;
  var lunchCount = 0.obs;
  var dinnerCount = 0.obs;

  Future fetchMealCount() async {
    String date = DateTime.now()
        .add(const Duration(days: 1))
        .toString()
        .substring(0, 10);

    var data = await FirebaseFirestore.instance
        .collection("meal_booking")
        .where("date", isEqualTo: date)
        .get();

    int b = 0;
    int l = 0;
    int d = 0;

    for (var item in data.docs) {
      if (item['breakfast'] == true) b++;
      if (item['lunch'] == true) l++;
      if (item['dinner'] == true) d++;
    }

    breakfastCount.value = b;
    lunchCount.value = l;
    dinnerCount.value = d;
  }
}
