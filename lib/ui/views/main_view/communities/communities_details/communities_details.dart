import 'package:brain_storm/core/data/models/communityresponse.dart';
import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/main_view/communities/communities_details/communitiesdetailscontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommunitiesDetails extends StatelessWidget {
  final Community community;

  const CommunitiesDetails({
    super.key,
    required this.community,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CommunitiesDetailsController(community));
    final iduser = SharedPrfrenceRepository().getLoggedInfo();
    print(iduser[2]);
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            SizedBox(
              height: screenHeight(20),
            ),
            Text(
              community.name,
              style: TextStyle(
                shadows: [
                  Shadow(
                    offset: Offset(2, 2),
                    blurRadius: 4.0,
                    color: Color.fromARGB(255, 188, 187, 187),
                  ),
                ],
                color: AppColor.chathamsBlue,
                fontSize: screenWidth(13),
                fontFamily: "AkayaKanadaka",
              ),
            ),
            Padding(
              padding: EdgeInsets.all(screenWidth(25)),
              child: Row(
                children: [
                  Text(
                    "${community.size}",
                    style: TextStyle(
                      fontSize: screenWidth(20),
                      fontWeight: FontWeight.w500,
                      color: Color.fromARGB(255, 142, 142, 142),
                    ),
                  ),
                  SizedBox(
                    width: screenWidth(30),
                  ),
                  Text(
                    "Members",
                    style: TextStyle(
                      fontSize: screenWidth(20),
                      fontWeight: FontWeight.w500,
                      color: Color.fromARGB(255, 142, 142, 142),
                    ),
                  ),
                  Spacer(),
                  InkWell(
                    onTap: () {
                      iduser[2] == community.adminName
                          ? controller.deleteCommunity()
                          : controller.toggleMembership();
                    },
                    child: Obx(() {
                      final bool member = controller.isMember.value;
                      return iduser[2] == community.adminName
                          ? Container(
                              height: screenWidth(13),
                              width: screenWidth(4),
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    offset: Offset(2, 7),
                                    blurRadius: 1.0,
                                    color: Color.fromARGB(255, 185, 184, 184),
                                  )
                                ],
                                color: AppColor.white,
                                border: Border.all(
                                  width: 2,
                                  color: Color.fromARGB(255, 183, 182, 182),
                                ),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Center(
                                child: Text(
                                  "Delete",
                                  style: TextStyle(
                                    color: AppColor.chathamsBlue,
                                    fontSize: screenWidth(20),
                                    fontFamily: "AkayaKanadaka",
                                  ),
                                ),
                              ),
                            )
                          : Container(
                              height: screenWidth(13),
                              width: screenWidth(4),
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    offset: Offset(2, 7),
                                    blurRadius: 1.0,
                                    color: Color.fromARGB(255, 185, 184, 184),
                                  )
                                ],
                                color: AppColor.white,
                                border: Border.all(
                                  width: 2,
                                  color: Color.fromARGB(255, 183, 182, 182),
                                ),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Center(
                                child: Text(
                                  member ? "Unfollow" : "Follow",
                                  style: TextStyle(
                                    color: AppColor.chathamsBlue,
                                    fontSize: screenWidth(20),
                                    fontFamily: "AkayaKanadaka",
                                  ),
                                ),
                              ),
                            );
                    }),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(screenWidth(40)),
              child: Row(children: [
                Text(
                  "nanoid: ",
                  style: TextStyle(
                    fontSize: screenWidth(20),
                    fontWeight: FontWeight.w500,
                    color: Color.fromARGB(255, 142, 142, 142),
                  ),
                ),
                SizedBox(
                  width: screenWidth(30),
                ),
                Text(
                  community.nanoid,
                  style: TextStyle(
                    fontSize: screenWidth(20),
                    fontWeight: FontWeight.w500,
                    color: Color.fromARGB(255, 142, 142, 142),
                  ),
                ),
              ]),
            ),
            Container(
              margin: EdgeInsets.all(screenWidth(20)),
              padding: EdgeInsets.all(screenWidth(20)),
              // height: screenWidth(0.89),
              width: screenWidth(1.2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                color: Color.fromARGB(255, 209, 249, 232),
                boxShadow: [
                  BoxShadow(
                    offset: Offset(2, 5),
                    blurRadius: 4.0,
                    color: Colors.grey,
                  )
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Description:",
                    style: TextStyle(
                      fontSize: screenWidth(20),
                      fontWeight: FontWeight.bold,
                      fontFamily: "AkayaKanadaka",
                      color: AppColor.chathamsBlue,
                    ),
                  ),
                  Text(
                    community.description.isNotEmpty
                        ? community.description
                        : "No description available",
                    style: TextStyle(
                      fontSize: screenWidth(25),
                      fontWeight: FontWeight.bold,
                      color: AppColor.chathamsBlue,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Community id : ",
                            style: TextStyle(
                              fontSize: screenWidth(20),
                              fontWeight: FontWeight.bold,
                              color: AppColor.chathamsBlue,
                            ),
                          ),
                          Text(
                            "${community.id}",
                            style: TextStyle(
                              fontSize: screenWidth(20),
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(255, 142, 142, 142),
                            ),
                          )
                        ],
                      ),

                      SizedBox(height: screenWidth(40)),

                      // Admin
                      Text(
                        "Admin:",
                        style: TextStyle(
                          fontSize: screenWidth(20),
                          fontWeight: FontWeight.bold,
                          color: AppColor.chathamsBlue,
                        ),
                      ),
                      Text(
                        community.adminName,
                        style: TextStyle(
                          fontSize: screenWidth(23),
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 142, 142, 142),
                        ),
                      ),

                      SizedBox(height: screenWidth(40)),

                      // Categories
                      Text(
                        "Categories:",
                        style: TextStyle(
                          fontSize: screenWidth(20),
                          fontWeight: FontWeight.bold,
                          color: AppColor.chathamsBlue,
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: community.categories
                            .map((c) => Text(
                                  "- ${c.name}",
                                  style: TextStyle(
                                    fontSize: screenWidth(23),
                                    fontWeight: FontWeight.bold,
                                    color: Color.fromARGB(255, 142, 142, 142),
                                  ),
                                ))
                            .toList(),
                      ),

                      SizedBox(height: screenWidth(40)),

                      // Users
                      Text(
                        "Users:",
                        style: TextStyle(
                          fontSize: screenWidth(20),
                          fontWeight: FontWeight.bold,
                          color: AppColor.chathamsBlue,
                        ),
                      ),
                      Container(
                        height: screenWidth(3),
                        child: ListView.builder(
                          itemCount: community.members.length,
                          itemBuilder: (context, index) {
                            final member = community.members[index];
                            return Center(
                              child: Text(
                                "@ ${member.name}",
                                style: TextStyle(
                                  fontSize: screenWidth(23),
                                  fontWeight: FontWeight.bold,
                                  color: Color.fromARGB(255, 142, 142, 142),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
