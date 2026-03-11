import 'package:brain_storm/core/data/repository/auth_repository.dart';
import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:brain_storm/ui/views/login_view/login_view.dart';
import 'package:brain_storm/ui/views/main_view/main_view.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EmailVerificationController extends GetxController {
  var isLoading = false.obs;
  var code = "".obs;

  String email = "";
  String name = "";

  @override
  void onInit() {
    super.onInit();

    List<String> info = SharedPrfrenceRepository().getLoggedInfo();
    print(info);
    if (info.isNotEmpty) {
      email = info[0];
      if (info.length > 2) name = info[2];
      print(name);
    }

    sendVerificationCode();
  }

  Future<void> sendVerificationCode() async {
    isLoading.value = true;
    final result =
        await AuthRepository().sendVerificationCode(email: email, name: name);
    result.fold(
      (error) => BotToast.showText(text: error),
      (response) => BotToast.showText(text: response.message),
    );
    isLoading.value = false;
  }

  void sendAgain() {
    sendVerificationCode();
  }

  Future<void> continueMethod() async {
    if (code.value.isEmpty) {
      BotToast.showText(text: "Please enter code");
      return;
    }

    isLoading.value = true;
    final result = await AuthRepository().sureCode(
      email: email,
      route: "verifyemail",
      token: code.value,
    );
    result.fold(
      (error) => BotToast.showText(text: error),
      (response) {
        BotToast.showText(text: response.message);
        Get.off(() => LoginView());
      },
    );
    isLoading.value = false;
  }
}
