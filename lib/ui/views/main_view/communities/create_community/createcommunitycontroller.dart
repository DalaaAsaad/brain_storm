import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/core/data/models/communityresponse.dart';
import 'package:brain_storm/core/data/repository/auth_repository.dart';
import 'package:brain_storm/ui/views/main_view/communities/communities.dart';
import 'package:brain_storm/ui/views/main_view/communities/create_community/create_community.dart';
import 'package:brain_storm/ui/views/main_view/main_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dartz/dartz.dart';

class CreateCommunityController extends GetxController {
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();

  var isLoading = false.obs;
  var categories = <Category>[].obs;
  var selectedCategories = <int>[].obs;

  final Repo = AuthRepository();

  Future<void> fetchCategories(String token) async {
    isLoading.value = true;

    final result = await Repo.getCategories(token);

    result.fold(
      (error) {
        Get.snackbar("Error", error);
      },
      (cats) {
        categories.value = cats;
      },
    );

    isLoading.value = false;
  }

  void toggleCategory(int id) {
    if (selectedCategories.contains(id)) {
      selectedCategories.remove(id);
    } else {
      selectedCategories.add(id);
    }
  }

  Future<void> createCommunity({
    required String token,
    required bool isPrivate,
  }) async {
    final name = nameController.text.trim();
    final desc = descriptionController.text.trim();
    final categoryIds = selectedCategories.toList();

    if (name.isEmpty || name.length > 20) {
      BotToast.showText(
          text: "Title is required and must not exceed 20 characters");
      return;
    }
    if (desc.isEmpty || desc.length > 100) {
      BotToast.showText(
          text: "Description is required and must not exceed 100 characters");
      return;
    }
    if (categoryIds.isEmpty) {
      BotToast.showText(text: "Please select at least one category");
      return;
    }

    isLoading.value = true;

    final result = await Repo.createCommunity(
      token: token,
      name: name,
      description: desc,
      isPrivate: isPrivate,
      joiningRequiresAdminApproval: false,
      puzzlesRequireAdminApproval: false,
      onlyAdminCanPost: false,
      categoryIds: categoryIds,
    );

    isLoading.value = false;

    result.fold(
      (error) => Get.snackbar("Error", error),
      (response) {
        Get.snackbar("Creation", "Community created successfully!");


      
      },
    );
  }
}
