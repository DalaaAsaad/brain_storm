import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/core/data/models/puzzlecommunity.dart';
import 'package:brain_storm/core/data/repository/auth_repository.dart';
import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:brain_storm/ui/views/main_view/main_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:io';

class OptionController extends GetxController {
  final controllers = List.generate(4, (_) => TextEditingController());
  var correctIndex = (-1).obs;
  File? image;

  OptionController({this.image});

  @override
  void onClose() {
    for (final c in controllers) {
      c.dispose();
    }
    super.onClose();
  }

  void setCorrectAnswer(int index) {
    correctIndex.value = index;
  }

  Future<void> createPuzzle(String title, String question) async {
    final values = controllers.map((c) => c.text.trim()).toList();

    if (values.any((v) => v.isEmpty)) {
      BotToast.showText(text: "Please fill all 4 options");
      return;
    }

    if (correctIndex.value == -1) {
      BotToast.showText(text: "Please select the correct answer");
      return;
    }

    final isCorrect =
        List.generate(values.length, (i) => i == correctIndex.value);
    final token = SharedPrfrenceRepository().getToken();
    final result = await AuthRepository().createPuzzle(
      token: token,
      title: title,
      question: question,
      level: 1,
      values: values,
      isCorrect: isCorrect,
      imagePath: image?.path,
    );

    result.fold(
      (error) => Get.snackbar("Error", error),
      (response) => {
        Get.snackbar("Success", "Puzzle created successfully"),
        if (Get.isRegistered<OptionController>()) {Get.offAll(() => MainView())}
      },
    );
  }

  Future<void> createCommunityPuzzle(
      String title, String question, int? community_id) async {
    final values = controllers.map((c) => c.text.trim()).toList();

    if (values.any((v) => v.isEmpty)) {
      BotToast.showText(text: "Please fill all 4 options");
      return;
    }

    if (correctIndex.value == -1) {
      BotToast.showText(text: "Please select the correct answer");
      return;
    }

    final isCorrect =
        List.generate(values.length, (i) => i == correctIndex.value);
    final token = SharedPrfrenceRepository().getToken();
    final result = await AuthRepository().createPuzzleInCommunity(
      token: token,
      title: title,
      question: question,
      level: 1,
      values: values,
      isCorrect: isCorrect,
      imagePath: image?.path,
      community_id: community_id!,
    );

    result.fold(
      (error) => Get.snackbar("Error", error),
      (response) => {
        Get.snackbar("Success", "Puzzle created successfully"),
        if (Get.isRegistered<OptionController>()) {Get.offAll(() => MainView())}
      },
    );
  }
}
