import 'package:evaluation/app/constants/app_constants.dart';
import 'package:evaluation/app/modules/home/controllers/home_controller.dart';
import 'package:evaluation/app/widgets/custom_circular_button.dart';
import 'package:evaluation/app/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class StartQuizView extends GetView {
  final HomeController controller = Get.find<HomeController>();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(
        20.0,
      ),
      child: Center(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: Get.height * 0.1,
              ),
              Image(
                image: AssetImage(
                  'assets/images/5.png',
                ),
                width: Get.width * 0.2,
                height: Get.height * 0.11,
                // fit: BoxFit.contain,
                fit: BoxFit.cover,
              ),
              CustomTextField(
                label: 'Enter Pin',
                keyboardType: TextInputType.name,
                errorColor: kOrangeColor,
                controller: controller.pinController,
                validator: (val) {
                  if (val!.isEmpty || val.length < 6) {
                    return 'Please Enter pin of length 6';
                  }
                },
              ),
              Spacer(),
              CustomCircularButton(
                width: Get.width * 0.8,
                height: Get.height * 0.06,
                text: 'Continue To Quiz',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    controller.proceedToQuiz(context);
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
