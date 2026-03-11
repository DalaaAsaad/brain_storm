import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/ui/views/reset_password_view/emailView/emailview.dart';
import 'package:brain_storm/ui/views/email_verification/email_verification.dart';
import 'package:brain_storm/ui/views/intro_view/intro_view.dart';
import 'package:brain_storm/ui/views/reset_password_view/reset_password_view.dart';
import 'package:brain_storm/ui/views/signup_view/signup_view.dart';
import 'package:brain_storm/ui/views/splash_view/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      builder: BotToastInit(),
      navigatorObservers: [BotToastNavigatorObserver()],
      debugShowCheckedModeBanner: false,
      home: SplashView(),
    );
  }
}
