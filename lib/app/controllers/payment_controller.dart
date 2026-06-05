import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PaymentController extends GetxController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  Future<void> makePayment(String meal, int amount) async {
    try {
      await firestore.collection("payments").add({
        "userId": auth.currentUser!.email,
        "meal": meal,
        "amount": amount,
        "date": Timestamp.now(),
      });

      Get.snackbar("Payment Success", "₹$amount paid for $meal");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}
