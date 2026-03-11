import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/core/data/repository/auth_repository.dart';
import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:brain_storm/ui/views/main_view/main_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginControlller extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;
  var isRemmber = false.obs;

  @override
  void onInit() {
    super.onInit();
    // final savedInfo = SharedPrfrenceRepository().getLoggedInfo();
    // if (savedInfo.isNotEmpty) {
    //   isRemmber.value = true;
    //   emailController.text = savedInfo[0];
    //   passwordController.text = savedInfo[1];
    // }
  }

  void login(GlobalKey<FormState> formKey) async {
    if (!formKey.currentState!.validate()) return;

    final email = emailController.text.trim();
    final password = passwordController.text;

    try {
      isLoading(true);

      final result =
          await AuthRepository().login(email: email, password: password);

      result.fold((errorMessage) {
        BotToast.showText(text: errorMessage);
      }, (loginResponse) {
        print(loginResponse.token);
        SharedPrfrenceRepository()
            .setLoggedInfo([email, password, loginResponse.user.name,]);
        SharedPrfrenceRepository().setLoggedIn(true);

        SharedPrfrenceRepository().setToken(loginResponse.token);
        print(loginResponse.token);

        Get.off(() => MainView());
      });
    } catch (e) {
      BotToast.showText(text: e.toString());
    } finally {
      isLoading(false);
    }
  }

  String? isValidValueUserName(String? value) {
    if (value == null || value.trim().isEmpty) return "please enter username";
    if (!GetUtils.isEmail(value.trim())) return "Enter a valid email";
    return null;
  }

  String? isValidValuePass(String? value) {
    if (value == null || value.isEmpty) return "please enter password";
    if (value.length < 6) return "Password must be at least 6 characters";
    return null;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
