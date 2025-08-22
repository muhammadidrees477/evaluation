import 'package:get/get.dart';

import 'package:evaluation/app/modules/Thome/bindings/thome_binding.dart';
import 'package:evaluation/app/modules/Thome/views/thome_view.dart';
import 'package:evaluation/app/modules/create_test/bindings/create_test_binding.dart';
import 'package:evaluation/app/modules/create_test/views/create_test_view.dart';
import 'package:evaluation/app/modules/home/bindings/home_binding.dart';
import 'package:evaluation/app/modules/home/views/home_view.dart';
import 'package:evaluation/app/modules/selection/bindings/selection_binding.dart';
import 'package:evaluation/app/modules/selection/views/selection_view.dart';
import 'package:evaluation/app/modules/signin/bindings/signin_binding.dart';
import 'package:evaluation/app/modules/signin/views/signin_view.dart';
import 'package:evaluation/app/modules/signup/bindings/signup_binding.dart';
import 'package:evaluation/app/modules/signup/views/signup_view.dart';
import 'package:evaluation/app/modules/splash/bindings/splash_binding.dart';
import 'package:evaluation/app/modules/splash/views/splash_view.dart';
import 'package:evaluation/app/modules/take_quiz/bindings/take_quiz_binding.dart';
import 'package:evaluation/app/modules/take_quiz/views/take_quiz_view.dart';
import 'package:evaluation/app/modules/teacher_test_view/bindings/teacher_test_view_binding.dart';
import 'package:evaluation/app/modules/teacher_test_view/views/teacher_test_view_view.dart';
import 'package:evaluation/app/modules/welcome/bindings/welcome_binding.dart';
import 'package:evaluation/app/modules/welcome/views/welcome_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.WELCOME,
      page: () => WelcomeView(),
      binding: WelcomeBinding(),
    ),
    GetPage(
      name: _Paths.SIGNIN,
      page: () => SigninView(),
      binding: SigninBinding(),
    ),
    GetPage(
      name: _Paths.SIGNUP,
      page: () => SignupView(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: _Paths.SELECTION,
      page: () => SelectionView(),
      binding: SelectionBinding(),
    ),
    GetPage(
      name: _Paths.THOME,
      page: () => ThomeView(),
      binding: ThomeBinding(),
    ),
    GetPage(
      name: _Paths.CREATE_TEST,
      page: () => CreateTestView(),
      binding: CreateTestBinding(),
    ),
    GetPage(
      name: _Paths.TEACHER_TEST_VIEW,
      page: () => TeacherTestViewView(),
      binding: TeacherTestViewBinding(),
    ),
    GetPage(
      name: _Paths.TAKE_QUIZ,
      page: () => TakeQuizView(),
      binding: TakeQuizBinding(),
    ),
  ];
}
