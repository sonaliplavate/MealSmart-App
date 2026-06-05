import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PriceController extends GetxController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> updatePrice(String meal, int price) async {
    await firestore.collection("meal_prices").doc(meal).set({"price": price});

    Get.snackbar("Success", "$meal price updated");
  }
}
