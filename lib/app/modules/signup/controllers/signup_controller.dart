import 'package:evaluation/app/constants/app_constants.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  late TextEditingController emailController;
  late TextEditingController nameController;
  late TextEditingController passwordController;
  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    nameController = TextEditingController();
  }

  @override
  void onReady() {
    super.onReady();
  }

  Future<void> signup(BuildContext context) async {
    Get.dialog(kCircularIndicatorCenter, barrierDismissible: false);
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );
      await FirebaseAuth.instance.currentUser!
          .updateDisplayName(nameController.text);
    } on FirebaseAuthException catch (e) {
      print(e);
      Get.back();
      if (e.code == 'weak-password') {
        ScaffoldMessenger.of(context).showSnackBar(
          customSnackBar(
            content: 'The password provided is too weak.',
          ),
        );
      } else if (e.code == 'email-already-in-use') {
        ScaffoldMessenger.of(context).showSnackBar(
          customSnackBar(
            content: 'The account already exists for that email.',
          ),
        );
      }
    } catch (error) {
      print(error);
      Get.back();
      ScaffoldMessenger.of(context).showSnackBar(
        customSnackBar(
          content: 'Signup Failed! Try Again.',
        ),
      );
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
  }
}
