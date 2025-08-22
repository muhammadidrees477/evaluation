import 'package:get/get.dart';

import '../controllers/teacher_test_view_controller.dart';

class TeacherTestViewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TeacherTestViewController>(
      () => TeacherTestViewController(),
    );
  }
}
