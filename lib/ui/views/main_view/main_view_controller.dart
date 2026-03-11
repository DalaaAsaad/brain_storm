import 'package:brain_storm/ui/views/main_view/main_view_widget/bottom_navigationbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class mainViewController extends GetxController {
  PageController pageController = PageController();
  BottomNavigationEnum selectedView = BottomNavigationEnum.HOME;
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  void jumpToPage(BottomNavigationEnum selectEnum, int index) {
    pageController.jumpToPage(
      index,
    );
  }

  void openDrower() {
    scaffoldKey.currentState!.openDrawer();
  }
}