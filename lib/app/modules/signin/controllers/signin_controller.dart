import 'package:evaluation/app/constants/app_constants.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SigninController extends GetxController {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void onReady() {
    super.onReady();
  }

  Future<void> signin(BuildContext context) async {
    Get.dialog(
      kCircularIndicatorCenter,
      barrierDismissible: false,
    );
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        Get.back();
        ScaffoldMessenger.of(context).showSnackBar(
          customSnackBar(
            content: 'No user found for that email.',
          ),
        );
      } else if (e.code == 'wrong-password') {
        Get.back();
        ScaffoldMessenger.of(context).showSnackBar(
          customSnackBar(
            content: 'Wrong password provided for that user.',
          ),
        );
      }
    } catch (error) {
      Get.back();
      ScaffoldMessenger.of(context).showSnackBar(
        customSnackBar(
          content: 'Sign in Failed! Try Again',
        ),
      );
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
  }
}
