import 'package:get/get.dart';

import '../controllers/take_quiz_controller.dart';

class TakeQuizBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<TakeQuizController>(
      TakeQuizController(),
    );
  }
}
