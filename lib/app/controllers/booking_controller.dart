import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class BookingController extends GetxController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  // BOOK MEAL
  Future<void> bookMeal(String mealType) async {
    try {
      await firestore.collection("bookings").add({
        "userId": auth.currentUser!.email,
        "mealType": mealType,
        "date": Timestamp.now(),
      });

      Get.snackbar("Success", "$mealType booked");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  // CANCEL MEAL
  Future<void> cancelMeal(String mealType) async {
    try {
      var data = await firestore
          .collection("bookings")
          .where("userId", isEqualTo: auth.currentUser!.email)
          .where("mealType", isEqualTo: mealType)
          .get();

      for (var doc in data.docs) {
        await firestore.collection("bookings").doc(doc.id).delete();
      }

      Get.snackbar("Cancelled", "$mealType cancelled");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}
