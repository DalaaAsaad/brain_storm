import 'package:brain_storm/ui/views/main_view/communities/communities.dart';
import 'package:brain_storm/ui/views/main_view/home_view/home_view.dart';
import 'package:brain_storm/ui/views/main_view/main_view_controller.dart';
import 'package:brain_storm/ui/views/main_view/main_view_widget/bottom_navigationbar.dart';
import 'package:brain_storm/ui/views/main_view/main_view_widget/side_menu.dart';
import 'package:brain_storm/ui/views/main_view/profile/profile.dart';
import 'package:brain_storm/ui/views/main_view/puzzle_create/puzzle_create.dart';
import 'package:brain_storm/ui/views/main_view/search/searchview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  mainViewController controller = Get.put(mainViewController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        key: controller.scaffoldKey,
        drawer: SideMenu(),
        bottomNavigationBar: CostumBottomNavigationBar(
          selected: controller.selectedView,
          onTap: (selectEnum, index) {
            setState(() {
              controller.selectedView = selectEnum;
            });
            controller.jumpToPage(selectEnum, index);
          },
        ),
        body: PageView(
          physics: const NeverScrollableScrollPhysics(),
          controller: controller.pageController,
          children: [
            HomeView(scaffoldKey: controller.scaffoldKey),
            Communities(scaffoldKey: controller.scaffoldKey),
            PuzzleCreate(scaffoldKey: controller.scaffoldKey),
            SearchView(scaffoldKey: controller.scaffoldKey),
            ProfileView(scaffoldKey: controller.scaffoldKey),
          ],
        ),
      ),
    );
  }
}
