import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/main_view/communities/create_community/createcommunitycontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateCommunity extends StatefulWidget {
  const CreateCommunity({super.key});

  @override
  State<CreateCommunity> createState() => _CreateCommunityState();
}

class _CreateCommunityState extends State<CreateCommunity> {
  bool isSwitched = false;

  final controller = Get.put(CreateCommunityController());

  @override
  void initState() {
    super.initState();

    final token = SharedPrfrenceRepository().getToken();
    controller.fetchCategories(token);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey.shade200,
        body: Obx(() {
          return controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : ListView(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      margin: EdgeInsetsDirectional.only(
                          top: 40, start: 20, end: 20),
                      width: screenWidth(1.1),
                      height: screenWidth(0.67),
                      decoration: BoxDecoration(
                        color: AppColor.white,
                        border: Border.all(
                          width: 2,
                          color: Color.fromARGB(255, 199, 212, 220),
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          bottomRight: Radius.circular(20),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Community name:",
                                style: TextStyle(
                                    color: AppColor.black,
                                    fontSize: screenWidth(13),
                                    fontFamily: "AkayaKanadaka"),
                              ),
                              Spacer(),
                              Icon(Icons.people_alt_outlined)
                            ],
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 226, 225, 225),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            margin: EdgeInsetsDirectional.only(
                                start: screenWidth(40), end: screenWidth(40)),
                            child: TextField(
                              controller: controller.nameController,
                              decoration: InputDecoration(
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Color.fromARGB(255, 211, 244, 254),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Text(
                            "Description",
                            style: TextStyle(
                                color: AppColor.black,
                                fontSize: screenWidth(13),
                                fontFamily: "AkayaKanadaka"),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 226, 225, 225),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            margin: EdgeInsetsDirectional.only(
                                start: screenWidth(40), end: screenWidth(40)),
                            child: TextField(
                              controller: controller.descriptionController,
                              maxLines: null,
                              decoration: InputDecoration(
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Color.fromARGB(255, 211, 244, 254),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Text(
                            "categories",
                            style: TextStyle(
                                color: AppColor.black,
                                fontSize: screenWidth(13),
                                fontFamily: "AkayaKanadaka"),
                          ),
                          Wrap(
                            spacing: 8,
                            children: controller.categories.map((category) {
                              final isSelected = controller.selectedCategories
                                  .contains(category.id);
                              return FilterChip(
                                label: Text(category.name),
                                selected: isSelected,
                                onSelected: (selected) {
                                  controller.toggleCategory(category.id);
                                },
                              );
                            }).toList(),
                          ),
                          Row(
                            children: [
                              Switch(
                                inactiveThumbColor: AppColor.gray,
                                activeColor: Color.fromARGB(255, 126, 202, 246),
                                value: isSwitched,
                                onChanged: (value) {
                                  setState(() {
                                    isSwitched = value;
                                  });
                                },
                              ),
                              Text(
                                "Private",
                                style: TextStyle(
                                    color: AppColor.black,
                                    fontSize: screenWidth(13),
                                    fontFamily: "AkayaKanadaka"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        final token = SharedPrfrenceRepository().getToken();
                        controller.createCommunity(
                          token: token,
                          isPrivate: isSwitched,
                        );
                      },
                      child: Container(
                        margin: EdgeInsetsDirectional.only(
                            bottom: screenWidth(20),
                            top: screenWidth(20),
                            start: screenWidth(6.6),
                            end: screenWidth(6.6)),
                        height: screenWidth(8),
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(2, 5),
                              blurRadius: 4.0,
                              color: Colors.grey,
                            )
                          ],
                          color: Color.fromARGB(255, 122, 193, 251),
                          border: Border.all(width: 2, color: Colors.white),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Center(
                          child: Text(
                            "Create",
                            style: TextStyle(
                                color: AppColor.black,
                                fontSize: screenWidth(13),
                                fontFamily: "AkayaKanadaka"),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
        }),
      ),
    );
  }
}
