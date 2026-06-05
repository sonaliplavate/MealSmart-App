import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AttendanceController extends GetxController {
  double messLat = 18.5204;
  double messLng = 73.8567;

  Future checkPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      Get.snackbar("Error", "Location Permission Denied");
    }
  }

  Future markAttendance(String mealType) async {
    await checkPermission();

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    print("User Lat: ${position.latitude}");
    print("User Lng: ${position.longitude}");

    double distance = Geolocator.distanceBetween(
      position.latitude,
      position.longitude,
      messLat,
      messLng,
    );

    print("Distance from mess: $distance");

    if (distance <= 6000) {
      // testing sathi 100 meter
      await FirebaseFirestore.instance.collection("attendance").add({
        "userId": FirebaseAuth.instance.currentUser!.uid,
        "mealType": mealType,
        "date": Timestamp.now(),
        "latitude": position.latitude,
        "longitude": position.longitude,
        "distance": distance,
      });

      Get.snackbar("Success", "Attendance Marked");
    } else {
      Get.snackbar("Error", "You are not in mess area");
    }
  }
}
