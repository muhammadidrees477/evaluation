import 'package:get/get.dart';

import '../controllers/thome_controller.dart';

class ThomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ThomeController>(
      () => ThomeController(),
    );
  }
}
