import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../views/admin/admin_dashboard.dart';
import '../views/user/user_dashboard.dart';
import '../views/auth/login_view.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // STATIC ADMIN
  final String adminEmail = "admin@mealsmart.com";
  final String adminPassword = "123456";

  // ================= REGISTER USER =================
  Future<void> registerUser(
    String name,
    String email,
    String address,
    String password,
  ) async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      String uid = userCredential.user!.uid;

      await _firestore.collection("users").doc(uid).set({
        "name": name,
        "email": email,
        "address": address,
        "role": "user",
      });

      // SUCCESS MESSAGE
      Get.snackbar(
        "Success",
        "Registration Successfully",
        snackPosition: SnackPosition.BOTTOM,
      );

      // LOGIN PAGE ला redirect
      Get.offAll(() => LoginView());
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    }
  }

  // ================= LOGIN =================
  void loginUser(String email, String password) async {
    try {
      // STATIC ADMIN LOGIN
      if (email == adminEmail && password == adminPassword) {
        Get.offAll(() => const AdminDashboard());
        return;
      }

      // USER LOGIN
      await _auth.signInWithEmailAndPassword(email: email, password: password);

      Get.snackbar(
        "Success",
        "Login Successful",
        snackPosition: SnackPosition.BOTTOM,
      );

      Get.offAll(() => const UserDashboard());
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    }
  }

  // ================= RESET PASSWORD =================
  void resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);

      Get.snackbar(
        "Email Sent",
        "Password reset link sent to your email",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    }
  }
}
