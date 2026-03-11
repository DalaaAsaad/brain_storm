import 'dart:io';
import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/login_view/login_view.dart';
import 'package:brain_storm/ui/views/main_view/main_view_widget/side_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class SideMenu extends StatelessWidget {
  SideMenu({super.key});

  final RxBool showOption = false.obs;
  final Rx<File?> selectedImage = Rx<File?>(null);
  final ImagePicker _picker = ImagePicker();
  List<String> lgedINfo = SharedPrfrenceRepository().getLoggedInfo();

  void toggleOption() => showOption.value = !showOption.value;

  Future<void> pickImageFromGallery() async {
    XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) selectedImage.value = File(image.path);
    showOption.value = false;
  }

  Future<void> pickImageFromCamera() async {
    XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) selectedImage.value = File(image.path);
    showOption.value = false;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: screenWidth(1.4),
      color: AppColor.gray,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsetsDirectional.only(
                top: screenWidth(10), bottom: screenWidth(10)),
            child: Obx(
              () => Column(
                children: [
                  Stack(
                    children: [
                      InkWell(
                        onTap:
                            selectedImage.value == null ? toggleOption : null,
                        child: Container(
                          height: screenWidth(4),
                          width: screenWidth(4),
                          decoration: BoxDecoration(
                            color: AppColor.black,
                            borderRadius: BorderRadius.circular(50),
                            image: selectedImage.value != null
                                ? DecorationImage(
                                    image: FileImage(selectedImage.value!),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                          ),
                          child: selectedImage.value == null
                              ? Center(
                                  child: Icon(
                                  Icons.person,
                                  size: screenWidth(8),
                                  color: AppColor.AeroBlue2,
                                ))
                              : null,
                        ),
                      ),
                      if (selectedImage.value != null)
                        Padding(
                          padding: EdgeInsetsDirectional.only(
                              start: screenWidth(5), top: screenWidth(5)),
                          child: InkWell(
                            onTap: toggleOption,
                            child: Container(
                              height: screenWidth(20),
                              width: screenWidth(20),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: Center(
                                  child: Icon(
                                Icons.edit,
                                color: AppColor.chathamsBlue,
                              )),
                            ),
                          ),
                        ),
                    ],
                  ),
                  Text(lgedINfo[2],
                      style: TextStyle(
                          color: AppColor.black, fontSize: screenWidth(20))),
                  Text(lgedINfo[0], style: TextStyle(color: AppColor.black)),
                  if (showOption.value)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        InkWell(
                          onTap: pickImageFromGallery,
                          child: Text('Gallery',
                              style: TextStyle(
                                  color: AppColor.AeroBlue2,
                                  fontSize: screenWidth(20))),
                        ),
                        InkWell(
                          onTap: pickImageFromCamera,
                          child: Text('Camera',
                              style: TextStyle(
                                  color: AppColor.AeroBlue2,
                                  fontSize: screenWidth(20))),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
          SideItem(
              icon: Icons.settings_outlined, title: 'Settings', onTap: () {}),
          SideItem(
              icon: Icons.notifications_outlined,
              title: 'Notifications',
              onTap: () {}),
          SideItem(icon: Icons.help_outline, title: 'Help & FAQ', onTap: () {}),
          SideItem(
              icon: Icons.help_outline,
              title: 'version 1.0 update',
              needClose: false,
              onTap: () {
                Get.to(LoginView());
              }),
        ],
      ),
    );
  }
}
