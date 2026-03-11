import 'dart:async';
import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/intro_view/intro_view.dart';
import 'package:brain_storm/ui/views/login_view/login_view.dart';
import 'package:brain_storm/ui/views/main_view/home_view/home_view.dart';
import 'package:brain_storm/ui/views/main_view/main_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

int activeDot = 0;
late Timer _timer;

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 2)).then((value) {
      _timer.cancel();
      print(SharedPrfrenceRepository().getFirstLunch());
      Get.off(SharedPrfrenceRepository().getFirstLunch()
          ? IntroView()
          : SharedPrfrenceRepository().getLoggedIn()
              ?MainView()
              : LoginView());
    });
    _timer = Timer.periodic(Duration(milliseconds: 250), (timer) {
      setState(() {
        activeDot = (activeDot + 1) % 2;
      });
    });
    super.initState();
  }

  Widget buildDot(int index) {
    bool isActive = index == activeDot;
    return AnimatedContainer(
      duration: Duration(milliseconds: 10),
      width: screenWidth(41.1),
      height: screenWidth(41.1),
      margin: EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: isActive ? AppColor.ChelseaGem : Colors.white,
        shape: BoxShape.circle,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.AeroBlue,
        body: Padding(
          padding: EdgeInsets.only(
              top: screenWidth(6.85), bottom: screenWidth(8.22)),
          child: Column(
            children: [
              Image.asset("assets/images/png/BrainStormImage.png"),
              Text(
                "BRAIN STORM",
                style: TextStyle(
                    color: AppColor.ChelseaGem,
                    fontWeight: FontWeight.w700,
                    fontStyle: FontStyle.italic,
                    fontSize: screenWidth(13.7)),
              ),
              SizedBox(
                height: screenWidth(2.74),
              ),
              buildDot(0),
              buildDot(1),
              SizedBox(
                height: screenWidth(8.22),
              ),
              Text(
                "Please wait ..",
                style: TextStyle(
                    fontWeight: FontWeight.w400, color: AppColor.black1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
