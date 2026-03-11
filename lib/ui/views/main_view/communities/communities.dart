import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:brain_storm/ui/shared/costum_widget/customappbar.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/main_view/communities/create_community/create_community.dart';
import 'package:brain_storm/ui/views/main_view/communities/communitiescontroller.dart';
import 'package:brain_storm/ui/views/main_view/communities/puzzlecommunity/puzzlecommunity.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Communities extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  Communities({super.key, required this.scaffoldKey});

  final CommunitiesController controller = Get.put(CommunitiesController());

  @override
  Widget build(BuildContext context) {
    controller.fetchCommunities();
    final userid = SharedPrfrenceRepository().getLoggedInfo();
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
              top: screenWidth(7),
              end: screenWidth(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'followed communities',
                  style: TextStyle(
                    fontSize: screenWidth(17),
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        offset: const Offset(2, 2),
                        blurRadius: 4.0,
                        color: const Color.fromARGB(255, 224, 224, 224),
                      )
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    Get.to(() => CreateCommunity())!.then((_) {
                      controller.fetchCommunities();
                    });
                  },
                  child: Icon(
                    Icons.group_add,
                    size: screenWidth(10),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: screenWidth(20)),
        Expanded(
          child: Obx(
            () {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.communities.isEmpty) {
                return const Center(child: Text("No communities found"));
              }

              return ListView.builder(
                padding: EdgeInsets.all(screenWidth(20)),
                itemCount: controller.communities.length,
                itemBuilder: (context, index) {
                  final community = controller.communities[index];
                  return InkWell(
                    onTap: () {
                      Get.to(
                        () => PuzzleCommunity(
                          community: controller.communities[index],
                        ),
                      );
                    },
                    child: Container(
                      height: screenWidth(3.1),
                      margin: EdgeInsets.only(bottom: screenWidth(20)),
                      padding: EdgeInsets.all(screenWidth(25)),
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          bottomRight: Radius.circular(20),
                        ),
                        color: AppColor.AeroBlue2,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            community.name,
                            style: TextStyle(
                              fontSize: screenWidth(25),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "admin: ${community.adminId}",
                            style: TextStyle(
                              fontSize: screenWidth(25),
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 142, 142, 142),
                            ),
                          ),
                          userid[2] == community.adminName
                              ? Container()
                              : Container(
                                  margin: EdgeInsetsDirectional.only(
                                    start: screenWidth(2),
                                    end: screenWidth(40),
                                    top: screenWidth(25),
                                  ),
                                  height: screenWidth(13),
                                  width: screenWidth(3),
                                  decoration: BoxDecoration(
                                    boxShadow: const [
                                      BoxShadow(
                                        offset: Offset(2, 7),
                                        blurRadius: 1.0,
                                        color:
                                            Color.fromARGB(255, 185, 184, 184),
                                      )
                                    ],
                                    color: AppColor.AeroBlue1,
                                    border: Border.all(
                                        width: 2, color: Colors.white),
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: InkWell(
                                    onTap: () => controller.toggleFollow(index),
                                    child: Center(
                                      child: Obx(() => Text(
                                            controller.followList[index].value
                                                ? "UnFollow"
                                                : "Follow",
                                            style: TextStyle(
                                              color: AppColor.black,
                                              fontSize: screenWidth(20),
                                              fontFamily: "AkayaKanadaka",
                                            ),
                                          )),
                                    ),
                                  ),
                                ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
