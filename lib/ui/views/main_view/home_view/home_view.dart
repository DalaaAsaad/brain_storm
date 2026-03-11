import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:brain_storm/ui/shared/costum_widget/customappbar.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/main_view/home_view/homeviewcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  HomeView({super.key, required this.scaffoldKey});

  final HomeViewController controller = Get.put(HomeViewController());

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(
          color: AppColor.AeroBlue2,
          scaffoldKey: scaffoldKey,
        ),
        Container(
          height: screenWidth(3.5),
          decoration: BoxDecoration(
            color: AppColor.AeroBlue2,
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(50),
            ),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              start: screenWidth(10),
              top: screenWidth(11),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  child: Icon(
                    Icons.person,
                    size: screenWidth(10),
                  ),
                ),
                SizedBox(width: screenWidth(30)),
                Text(
                  SharedPrfrenceRepository().getLoggedInfo()[2],
                  style: TextStyle(
                    fontSize: screenWidth(15),
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        offset: const Offset(2, 2),
                        blurRadius: 4.0,
                        color: Color.fromARGB(255, 132, 206, 245),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: screenWidth(100)),
        Expanded(
          child: Obx(
            () => ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.all(screenWidth(20)),
              itemCount: controller.puzzles.length,
              itemBuilder: (context, index) {
                final puzzle = controller.puzzles[index];
                return InkWell(
                  onTap: () {
                    controller.openPuzzle(puzzle.id);
                  },
                  child: Container(
                    margin: EdgeInsets.only(bottom: screenWidth(20)),
                    height: screenWidth(2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          offset: Offset(2, 5),
                          blurRadius: 4.0,
                          color: Colors.grey,
                        )
                      ],
                    ),
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            puzzle.imageUrl.startsWith("http")
                                ? puzzle.imageUrl
                                : "https://b3207367e97d.ngrok-free.app${puzzle.imageUrl}",
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.black.withOpacity(0.3),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(screenWidth(25)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                puzzle.title,
                                style: TextStyle(
                                  fontSize: screenWidth(20),
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                puzzle.question,
                                style: TextStyle(
                                  fontSize: screenWidth(15),
                                  color: Colors.white,
                                  fontFamily: "AkayaKanadaka",
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Spacer(),
                              Row(
                                children: [
                                  Text(
                                    "@${puzzle.username}",
                                    style: TextStyle(
                                      fontSize: screenWidth(20),
                                      color: Colors.white,
                                    ),
                                  ),
                                  const Spacer(),
                                  InkWell(
                                    onTap: () {
                                      controller.star.value =
                                          !controller.star.value;
                                    },
                                    child: Obx(() {
                                      return Icon(
                                        controller.star.value
                                            ? Icons.star_sharp
                                            : Icons.star_outline_rounded,
                                        color: Colors.yellow,
                                        size: screenWidth(13),
                                      );
                                    }),
                                  ),
                                  Text(
                                    puzzle.category,
                                    style: TextStyle(
                                      fontSize: screenWidth(20),
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
