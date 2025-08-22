import 'package:auto_size_text/auto_size_text.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:evaluation/app/routes/app_pages.dart';
import 'package:evaluation/app/widgets/custom_circular_button.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/welcome_controller.dart';

class WelcomeView extends GetView<WelcomeController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kOrangeColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Placeholder(
          //   fallbackWidth: Get.width * 0.2,
          //   fallbackHeight: Get.height * 0.1,
          // ),
          Padding(
            padding: EdgeInsets.only(
              left: 20,
            ),
            child: Image(
              image: AssetImage(
                'assets/images/2.png',
              ),
              width: Get.width * 0.3,
              height: Get.height * 0.15,
              // fit: BoxFit.contain,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(
            height: Get.height * 0.02,
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: 20.0,
            ),
            child: AutoSizeText(
              'Welcome'.toUpperCase(),
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: kWhiteColor,
                fontSize: 40,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: 20.0,
            ),
            child: AutoSizeText(
              'Let\'s Asses'.toUpperCase(),
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: kWhiteColor,
                fontSize: 36,
              ),
            ),
          ),
          SizedBox(
            height: Get.height * 0.02,
          ),
          Container(
            width: Get.width,
            height: Get.height * 0.2,
            color: kWhiteColor,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomCircularButton(
                  width: Get.width * 0.3,
                  height: Get.height * 0.06,
                  text: 'Sign In',
                  onPressed: () {
                    //routing:next page
                    Get.offAllNamed(Routes.SIGNIN);
                  },
                  color: kOrangeColor,
                ),
                SizedBox(
                  width: 20,
                ),
                CustomCircularButton(
                  width: Get.width * 0.3,
                  height: Get.height * 0.06,
                  text: 'Sign Up>',
                  onPressed: () {
                    Get.offAllNamed(Routes.SIGNUP);
                  },
                  color: kBlackColor.withOpacity(0.15),
                  textColor: kBlackColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
