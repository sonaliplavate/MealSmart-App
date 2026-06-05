import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FoodMenuController extends GetxController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> addMenu(String breakfast, String lunch, String dinner) async {
    try {
      await firestore.collection("menu").add({
        "breakfast": breakfast,
        "lunch": lunch,
        "dinner": dinner,
        "date": Timestamp.now(),
      });

      Get.snackbar("Success", "Menu Added Successfully");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}
