import 'package:brain_storm/ui/views/main_view/communities/createpuzzleincommunity/createpuzzleincommunitycontroller.dart';
import 'package:brain_storm/ui/views/main_view/puzzle_create/puzzlecreatecontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:brain_storm/ui/shared/costum_widget/customappbar.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';

class CreatePuzzleInCommunity extends StatelessWidget {
final int community_id;
  final CreatePuzzleInCommunityController controller =
      Get.put(CreatePuzzleInCommunityController());

  CreatePuzzleInCommunity({super.key, required this.community_id,});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey.shade200,
        body: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  Obx(() {
                    return Container(
                      margin: EdgeInsets.all(screenWidth(50)),
                      width: screenWidth(1.14),
                      height: screenWidth(1.7),
                      decoration: BoxDecoration(
                        border: Border.all(width: 2, color: AppColor.grey1),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          bottomRight: Radius.circular(20),
                        ),
                      ),
                      child: InkWell(
                        onTap: controller.pickImage,
                        child: controller.selectedImage.value == null
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.image_outlined,
                                      size: screenWidth(10),
                                      color: const Color.fromARGB(
                                          255, 121, 120, 120),
                                    ),
                                    Text(
                                      "Upload image (Optional)",
                                      style: TextStyle(
                                        color: const Color.fromARGB(
                                            255, 121, 120, 120),
                                        fontSize: screenWidth(20),
                                        fontFamily: "AkayaKanadaka",
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : Image.file(
                                controller.selectedImage.value!,
                                fit: BoxFit.cover,
                              ),
                      ),
                    );
                  }),
                  Padding(
                    padding: EdgeInsetsDirectional.only(start: screenWidth(20)),
                    child: Text(
                      "Title :",
                      style: TextStyle(
                        color: AppColor.chathamsBlue,
                        fontSize: screenWidth(15),
                        fontFamily: "AkayaKanadaka",
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsetsDirectional.only(
                      start: screenWidth(8),
                      end: screenWidth(40),
                    ),
                    child: TextField(
                      controller: controller.titleController,
                      decoration: InputDecoration(
                        hintText: "Enter title (max 20 chars)",
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            width: 2,
                            color: Color.fromARGB(255, 223, 221, 221),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.only(start: screenWidth(20)),
                    child: Text(
                      "Question :",
                      style: TextStyle(
                        color: AppColor.chathamsBlue,
                        fontSize: screenWidth(15),
                        fontFamily: "AkayaKanadaka",
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsetsDirectional.only(
                      start: screenWidth(8),
                      end: screenWidth(40),
                    ),
                    child: TextField(
                      controller: controller.questionController,
                      decoration: InputDecoration(
                        hintText: "Enter question (max 40 chars)",
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            width: 2,
                            color: Color.fromARGB(255, 223, 221, 221),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                      start: screenWidth(20),
                      top: screenWidth(40),
                    ),
                    child: Text(
                      "How would you like the answer to be? Click next to continue:",
                      style: TextStyle(
                        color: AppColor.chathamsBlue,
                        fontSize: screenWidth(22),
                        fontFamily: "AkayaKanadaka",
                      ),
                    ),
                  ),
                  Obx(() => Column(
                        children: [
                          RadioListTile<String>(
                            title: Text(
                              "Options",
                              style: TextStyle(
                                color: AppColor.chathamsBlue,
                                fontSize: screenWidth(22),
                                fontFamily: "AkayaKanadaka",
                              ),
                            ),
                            value: 'options',
                            groupValue: controller.answerType.value,
                            onChanged: (value) =>
                                controller.setAnswerType(value!),
                          ),
                          RadioListTile<String>(
                            title: Text(
                              "Input field",
                              style: TextStyle(
                                color: AppColor.chathamsBlue,
                                fontSize: screenWidth(22),
                                fontFamily: "AkayaKanadaka",
                              ),
                            ),
                            value: 'input',
                            groupValue: controller.answerType.value,
                            onChanged: (value) =>
                                controller.setAnswerType(value!),
                          ),
                        ],
                      )),
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                        start: screenWidth(20), top: screenWidth(30)),
                    child: Text(
                      "Select Category:",
                      style: TextStyle(
                        color: AppColor.chathamsBlue,
                        fontSize: screenWidth(15),
                        fontFamily: "AkayaKanadaka",
                      ),
                    ),
                  ),
                  Obx(() => Column(
                        children: [
                          RadioListTile<String>(
                            title: Text(
                              "Math",
                              style: TextStyle(
                                color: AppColor.chathamsBlue,
                                fontSize: screenWidth(22),
                                fontFamily: "AkayaKanadaka",
                              ),
                            ),
                            value: "math",
                            groupValue: controller.selectedCategory.value,
                            onChanged: (value) {
                              controller.selectedCategory.value = value!;
                            },
                          ),
                          RadioListTile<String>(
                            title: Text(
                              "Science",
                              style: TextStyle(
                                color: AppColor.chathamsBlue,
                                fontSize: screenWidth(22),
                                fontFamily: "AkayaKanadaka",
                              ),
                            ),
                            value: "science",
                            groupValue: controller.selectedCategory.value,
                            onChanged: (value) {
                              controller.selectedCategory.value = value!;
                            },
                          ),
                          RadioListTile<String>(
                            title: Text(
                              "Geo",
                              style: TextStyle(
                                color: AppColor.chathamsBlue,
                                fontSize: screenWidth(22),
                                fontFamily: "AkayaKanadaka",
                              ),
                            ),
                            value: "geo",
                            groupValue: controller.selectedCategory.value,
                            onChanged: (value) {
                              controller.selectedCategory.value = value!;
                            },
                          ),
                          RadioListTile<String>(
                            title: Text(
                              "History",
                              style: TextStyle(
                                color: AppColor.chathamsBlue,
                                fontSize: screenWidth(22),
                                fontFamily: "AkayaKanadaka",
                              ),
                            ),
                            value: "history",
                            groupValue: controller.selectedCategory.value,
                            onChanged: (value) {
                              controller.selectedCategory.value = value!;
                            },
                          ),
                          RadioListTile<String>(
                            title: Text(
                              "Other",
                              style: TextStyle(
                                color: AppColor.chathamsBlue,
                                fontSize: screenWidth(22),
                                fontFamily: "AkayaKanadaka",
                              ),
                            ),
                            value: "other",
                            groupValue: controller.selectedCategory.value,
                            onChanged: (value) {
                              controller.selectedCategory.value = value!;
                            },
                          ),
                        ],
                      )),
                  Container(
                    margin: EdgeInsetsDirectional.only(
                      bottom: screenWidth(30),
                      top: screenWidth(30),
                      start: screenWidth(5),
                      end: screenWidth(5),
                    ),
                    height: screenWidth(9),
                    decoration: BoxDecoration(
                      boxShadow: const [
                        BoxShadow(
                          offset: Offset(2, 5),
                          blurRadius: 4.0,
                          color: Colors.grey,
                        )
                      ],
                      color: const Color.fromARGB(255, 122, 193, 251),
                      border: Border.all(width: 2, color: Colors.white),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: InkWell(
                      onTap:()=> controller.goNext(community_id),
                      child: Center(
                        child: Text(
                          "next",
                          style: TextStyle(
                            color: AppColor.black,
                            fontSize: screenWidth(14),
                            fontFamily: "AkayaKanadaka",
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
