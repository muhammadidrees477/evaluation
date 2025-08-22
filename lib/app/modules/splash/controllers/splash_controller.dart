import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evaluation/app/routes/app_pages.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
//NNP(UA)
class SplashController extends GetxController {
  @override
  Future<void> onInit() async {
    FirebaseAuth.instance.authStateChanges().listen((user) async {
      if (user != null) {
        QuerySnapshot<Map<String, dynamic>> data = await FirebaseFirestore
            .instance
            .collection('users')
            .where('id', isEqualTo: user.uid)
            .limit(1)
            .get();
        if (data.docs.isEmpty) {
          Get.offAllNamed(Routes.SELECTION);
        } else {
          if (data.docs[0]['type'] == 'Teacher') {
            Get.offAllNamed(Routes.THOME);
          } else {
            Get.offAllNamed(Routes.HOME);
          }
        }
      } else {
        Get.offAllNamed(Routes.WELCOME);
      }
    });
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}
}
