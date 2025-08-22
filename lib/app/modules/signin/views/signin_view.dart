import 'package:auto_size_text/auto_size_text.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:evaluation/app/routes/app_pages.dart';
import 'package:evaluation/app/widgets/custom_circular_button.dart';
import 'package:evaluation/app/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/signin_controller.dart';

class SigninView extends GetView<SigninController> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kOrangeColor,
      body: Center(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: Get.height * 0.15,
                ),
                Image(
                  image: AssetImage(
                    'assets/images/3.png',
                  ),
                  width: Get.width * 0.3,
                  height: Get.height * 0.15,
                  // fit: BoxFit.contain,
                  fit: BoxFit.cover,
                ),
                SizedBox(
                  height: Get.height * 0.02,
                ),
                AutoSizeText(
                  'Welcome Back',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: kWhiteColor,
                    fontSize: 24,
                  ),
                ),
                SizedBox(
                  height: Get.height * 0.02,
                ),
                CustomTextField(
                  label: 'Email',
                  keyboardType: TextInputType.name,
                  controller: controller.emailController,
                  validator: (val) {
                    if (!val!.isEmail) {
                      return 'Please Enter valid Email address';
                    }
                  },
                ),
                CustomTextField(
                  label: 'Password',
                  keyboardType: TextInputType.visiblePassword,
                  controller: controller.passwordController,
                  isPassword: true,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Please Enter your Password';
                    }
                  },
                ),
                SizedBox(
                  height: Get.height * 0.02,
                ),
                CustomCircularButton(
                  width: Get.width * 0.85,
                  height: Get.height * 0.06,
                  text: 'Sign in',
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      controller.signin(context);
                    }
                  },
                  color: kBlackColor,
                  isCircular: true,
                ),
                SizedBox(
                  height: Get.height * 0.02,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AutoSizeText(
                      'Don\'t have an account?',
                      maxLines: 1,
                      style: TextStyle(
                        color: kBlackColor,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.offNamed(Routes.SIGNUP);
                      },
                      child: AutoSizeText(
                        'Sign up now',
                        maxLines: 1,
                        style: TextStyle(
                          color: kWhiteColor,
                          decoration: TextDecoration.underline,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
