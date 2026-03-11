import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:brain_storm/ui/shared/costum_widget/customappbar.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/main_view/search/searchviewcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchView extends StatefulWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  const SearchView({super.key, required this.scaffoldKey});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final SearchViewController controller = Get.put(SearchViewController());
  final prefs = SharedPrfrenceRepository();
  final TextEditingController searchCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(
          color: Colors.grey.shade200,
          scaffoldKey: widget.scaffoldKey,
        ),
        backgroundColor: Colors.grey.shade200,
        body: Column(
          children: [
            Container(
              height: screenWidth(8),
              width: screenWidth(1.1),
              margin: EdgeInsetsDirectional.only(start: screenWidth(23.5)),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColor.gray),
              ),
              child: TextField(
                controller: searchCtrl,
                onSubmitted: (value) {
                  final token = prefs.getToken();
                  controller.searchCommunities(token, value);
                },
                decoration: InputDecoration(
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  hintText: "Search Community...",
                  hintStyle: TextStyle(
                    color: AppColor.gray,
                    fontSize: screenWidth(20),
                  ),
                  icon: Padding(
                    padding: EdgeInsetsDirectional.only(start: screenWidth(40)),
                    child: Icon(
                      Icons.search_outlined,
                      color: AppColor.black,
                      size: screenWidth(10),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: screenWidth(25)),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return Center(child: CircularProgressIndicator());
                }

                if (controller.errorMessage.isNotEmpty) {
                  return Center(child: Text(controller.errorMessage.value));
                }

                if (controller.communities.isEmpty) {
                  return Center(child: Text("No communities found"));
                }

                return ListView.builder(
                  itemCount: controller.communities.length,
                  itemBuilder: (context, index) {
                    final community = controller.communities[index];
                    return Card(
                      color: AppColor.AeroBlue2,
                      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        leading: Icon(Icons.group, color: AppColor.black),
                        title: Text(
                          community.name,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          community.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: InkWell(
                          onTap: () => controller.toggleFollow(index),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppColor.black),
                            ),
                            child: Obx(() => Text(
                                  controller.followList[index].value
                                      ? "UnFollow"
                                      : "Follow",
                                  style: TextStyle(
                                    color: AppColor.black,
                                    fontSize: screenWidth(25),
                                    fontFamily: "AkayaKanadaka",
                                  ),
                                )),
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
