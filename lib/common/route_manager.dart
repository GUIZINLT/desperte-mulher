import 'package:flutter/material.dart';

import '../Screens/Quiz/quiz_page.dart';
import '../Screens/login/login_page.dart';
import '../Screens/photo/photo_page.dart';
import '../Screens/profile/profile_page.dart';
import '../Screens/registration/register_page.dart';
import '../Screens/result/result_page.dart';
import '../Screens/welcome/welcome_page.dart';
import '../core/theme/app_theme.dart';
import 'app_routes.dart';

Widget createMaterialApp() {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Desperte Mulher',
    theme: AppTheme.lightTheme,
    initialRoute: AppRoutes.welcomePage,
    routes: {
      AppRoutes.welcomePage: (_) => const WelcomePage(),
      AppRoutes.quizPage: (_) => const QuizPage(),
      AppRoutes.resultPage: (_) => const ResultPage(),
      AppRoutes.loginPage: (_) => LoginPage(),
      AppRoutes.profilePage: (_) => ProfilePage(),
      AppRoutes.registerPage: (_) => RegisterPage(),
      AppRoutes.photoPage: (_) => SelectPhotoPage(),
    },
  );
}