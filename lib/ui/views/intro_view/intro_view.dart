import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/login_view/login_view.dart';
import 'package:brain_storm/ui/views/signup_view/signup_view.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class IntroView extends StatefulWidget {
  const IntroView({super.key});

  @override
  State<IntroView> createState() => _IntroViewState();
}

int currentPage = 0;

class _IntroViewState extends State<IntroView> {
  late PageController _pageController;

  @override
  void initState() {
    SharedPrfrenceRepository().setFirstLunch(false);
    _pageController = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: AppColor.AeroBlue,
          body: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                    top: screenWidth(20.55), left: screenWidth(1.22)),
                child: InkWell(
                  onTap: () {
                    Get.off(() => SignupView());
                  },
                  child: Text(
                    "skip",
                    style: TextStyle(
                        fontSize: screenWidth(22.8),
                        fontWeight: FontWeight.w600,
                        color: AppColor.black),
                  ),
                ),
              ),
              Container(
                height: screenWidth(0.747),
                child: PageView(
                  onPageChanged: (value) {
                    setState(() {
                      currentPage = value;
                    });
                  },
                  controller: _pageController,
                  children: [
                    makePage(
                      image: "assets/images/png/introPageOne.png",
                      title: "Welcome to BrainStorm!",
                      content:
                          "Think fast, solve faster ! A puzzle game that challenges your logic,speed, and creativity.",
                    ),
                    makePage(
                      image: "assets/images/png/introPageTow.png",
                      title: "How to Play",
                      content:
                          "Solve puzzles, Create a unique puzzle to challenge your friends, and participate in communities",
                      reverse: true,
                    ),
                    makePage(
                      image: "assets/images/png/introPageThree.png",
                      title: "Challenge Yourself!",
                      content:
                          "Daily brain-training puzzles to keep you sharp.Let the BrainStorm begin",
                    )
                  ],
                ),
              ),
              DotsIndicator(
                dotsCount: 3,
                position: currentPage + 0.0,
                decorator: DotsDecorator(activeColor: AppColor.chathamsBlue),
              ),
              currentPage == 2
                  ? InkWell(
                      onTap: () {
                        Get.off(() => LoginView());
                      },
                      child: Text(
                        "Finish",
                        style: TextStyle(
                            fontSize: screenWidth(13.7),
                            color: AppColor.chathamsBlue,
                            fontFamily: "AkayaKanadaka"),
                      ),
                    )
                  : SizedBox(),
            ],
          )),
    );
  }
}

Widget makePage({image, title, content, reverse = false}) {
  return Container(
    child: Padding(
      padding: EdgeInsets.only(
          top: screenWidth(82.2),
          bottom: screenWidth(41.1),
          left: screenWidth(20.55),
          right: screenWidth(20.55)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          reverse
              ? Image.asset(image)
              : SizedBox(
                  height: screenWidth(13.7),
                ),
          Text(
            title,
            style: TextStyle(
                fontSize: screenWidth(13.7),
                color: AppColor.chathamsBlue,
                fontFamily: "AkayaKanadaka"),
          ),
          Container(
            child: Text(
              content,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: screenWidth(31.61),
                  color: AppColor.black1,
                  fontFamily: "AkayaKanadaka"),
            ),
          ),
          SizedBox(
            height: screenWidth(8.22),
          ),
          reverse
              ? SizedBox(
                  height: screenWidth(13.7),
                )
              : Image.asset(image)
        ],
      ),
    ),
  );
}
