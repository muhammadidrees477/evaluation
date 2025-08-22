import 'package:evaluation/app/constants/app_constants.dart';
import 'package:evaluation/app/modules/Thome/controllers/thome_controller.dart';
import 'package:evaluation/app/widgets/custom_circular_button.dart';
import 'package:evaluation/app/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class AddCourseView extends GetView {
  final ThomeController controller = Get.find<ThomeController>();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Container(
      // decoration: BoxDecoration(
      //   image: DecorationImage(
      //     image: AssetImage(
      //       'assets/images/.png',
      //     ),
      //   ),
      // ),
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
                label: 'Course Title',
                keyboardType: TextInputType.name,
                errorColor: kOrangeColor,
                controller: controller.courseTitleController,
                validator: (val) {
                  if (val!.isEmpty) {
                    return 'Please Enter course name';
                  }
                },
              ),
              Spacer(),
              CustomCircularButton(
                width: Get.width * 0.8,
                height: Get.height * 0.06,
                text: 'Add Course',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    controller.addCourse(context);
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
