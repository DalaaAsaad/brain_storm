import 'dart:io';

import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/ui/views/main_view/puzzle_create/input_field_view/input_field_view.dart';
import 'package:brain_storm/ui/views/main_view/puzzle_create/option_view/option_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class CreatePuzzleInCommunityController extends GetxController {
  RxString selectedCategory = "".obs;

  Rxn<File?> selectedImage = Rxn<File>();
  RxString answerType = "".obs;
  final ImagePicker _picker = ImagePicker();
  final List<String> categories = [
    "Math",
    "Science",
    "geo",
    "history",
    "programming",
    "other"
  ];

  final titleController = TextEditingController();
  final questionController = TextEditingController();

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }

  void goNext(int community_id) {
    if (selectedCategory.value.isEmpty) {
      BotToast.showText(text: "Please select a category");
      return;
    }

    if (titleController.text.trim().isEmpty ||
        questionController.text.trim().isEmpty) {
      BotToast.showText(text: "Title and Question cannot be empty");
      return;
    }

    if (titleController.text.length > 20) {
      BotToast.showText(text: "Title must be less than 20 characters");
      return;
    }

    if (questionController.text.length > 60) {
      BotToast.showText(text: "Question must be less than 40 characters");
      return;
    }

    if (answerType.value == 'options') {
      Get.to(() => OptionView(
            question: questionController.text,
            image: selectedImage.value,
            title: titleController.text,
            community_id: community_id,
          ));
    } else if (answerType.value == 'input') {
      Get.to(() => OptionView(
            question: questionController.text,
            image: selectedImage.value,
            title: titleController.text,
          ));
    } else {
      Get.snackbar("Error", "Please select an answer type",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  void setAnswerType(String type) {
    answerType.value = type;
    update();
  }
}
