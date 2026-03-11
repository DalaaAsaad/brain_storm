import 'package:brain_storm/core/data/models/communityresponse.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/main_view/communities/communities_details/communities_details.dart';
import 'package:brain_storm/ui/views/main_view/communities/createpuzzleincommunity/createpuzzleincommunity.dart';
import 'package:brain_storm/ui/views/main_view/communities/puzzlecommunity/puzzlecommunitycontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PuzzleCommunity extends StatelessWidget {
  final Community community;

  PuzzleCommunity({
    super.key,
    required this.community,
  });

  @override
  Widget build(BuildContext context) {
    final PuzzleCommunityController controller =
        Get.put(PuzzleCommunityController(community: community));

    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 224, 224, 224),
        body: Column(
          children: [
            Container(
              height: screenWidth(3),
              decoration: BoxDecoration(
                color: AppColor.AeroBlue2,
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(50),
                ),
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  start: screenWidth(10),
                  top: screenWidth(8),
                  end: screenWidth(10),
                ),
                child: Row(
                  children: [
                    SizedBox(width: screenWidth(33)),
                    InkWell(
                      onTap: () {
                        Get.to(CommunitiesDetails(
                          community: community,
                        ));
                      },
                      child: Text(
                        controller.community.name,
                        style: TextStyle(
                          fontSize: screenWidth(17),
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              offset: const Offset(2, 2),
                              blurRadius: 4.0,
                              color: const Color.fromARGB(255, 185, 185, 185),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Spacer(),
                    InkWell(
                      onTap: () {
                        Get.to(CreatePuzzleInCommunity(
                            community_id: community.id));
                      },
                      child: Icon(
                        Icons.add,
                        size: screenWidth(10),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: screenWidth(100)),
            Expanded(
              child: Obx(
                () {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (controller.puzzleCommunity.isEmpty) {
                    return const Center(child: Text("No puzzles found"));
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.all(screenWidth(20)),
                    itemCount: controller.puzzleCommunity.length,
                    itemBuilder: (context, index) {
                      final puzzle = controller.puzzleCommunity[index];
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            puzzle.title,
                                            style: TextStyle(
                                              fontSize: screenWidth(20),
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                          Spacer(),
                                          InkWell(
                                            onTap: () {
                                              controller.star.value =
                                                  !controller.star.value;
                                            },
                                            child: Obx(() {
                                              return Icon(
                                                controller.star.value
                                                    ? Icons.star_sharp
                                                    : Icons
                                                        .star_outline_rounded,
                                                color: Colors.yellow,
                                                size: screenWidth(13),
                                              );
                                            }),
                                          ),
                                        ],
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
                                            "By: ${puzzle.username}",
                                            style: TextStyle(
                                              fontSize: screenWidth(20),
                                              color: Colors.white,
                                            ),
                                          ),
                                          const Spacer(),
                                          Text(
                                            "Votes: ${puzzle.votesUp - puzzle.votesDown}",
                                            style: TextStyle(
                                              fontSize: screenWidth(20),
                                              color: Colors.white,
                                            ),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ));
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
