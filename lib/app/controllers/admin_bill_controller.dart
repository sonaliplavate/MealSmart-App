import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BillController extends GetxController {
  var userBills = [].obs;

  int breakfastPrice = 40;
  int lunchPrice = 70;
  int dinnerPrice = 70;

  Future fetchBills() async {
    var users = await FirebaseFirestore.instance.collection("users").get();

    List result = [];

    for (var user in users.docs) {
      String userId = user.id;
      String name = user['name'];

      // Payment Status
      String status = user.data().containsKey('paymentStatus')
          ? user['paymentStatus']
          : "Pending";

      int breakfast = 0;
      int lunch = 0;
      int dinner = 0;

      var attendance = await FirebaseFirestore.instance
          .collection("attendance")
          .where("userId", isEqualTo: userId)
          .get();

      for (var item in attendance.docs) {
        String meal = item['mealType'];

        if (meal == "Breakfast") {
          breakfast++;
        }

        if (meal == "Lunch") {
          lunch++;
        }

        if (meal == "Dinner") {
          dinner++;
        }
      }

      int total =
          (breakfast * breakfastPrice) +
          (lunch * lunchPrice) +
          (dinner * dinnerPrice);

      result.add({
        "id": userId,
        "name": name,
        "breakfast": breakfast,
        "lunch": lunch,
        "dinner": dinner,
        "total": total,
        "status": status,
      });
    }

    userBills.value = result;
  }

  Future updatePayment(String userId, String status) async {
    await FirebaseFirestore.instance.collection("users").doc(userId).update({
      "paymentStatus": status,
    });

    fetchBills();
  }
}
