import 'package:brain_storm/core/data/repository/auth_repository.dart';
import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:brain_storm/ui/views/email_verification/email_verification.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final usernameController = TextEditingController(); // Username added

  var isLoading = false.obs;

  void signup(GlobalKey<FormState> formKey) async {
    if (!formKey.currentState!.validate()) return;

    final email = emailController.text.trim();
    final password = passwordController.text;
    final passwordConfirmation = confirmPasswordController.text;
    final username = usernameController.text.trim();

    try {
      isLoading(true);

      final result = await AuthRepository().signup(
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
        name: username, // send username to API
      );

      result.fold((errorMessage) {
        BotToast.showText(text: errorMessage);
      }, (userResponse) async {
        await SharedPrfrenceRepository().setUserId(userResponse.user.id);
        SharedPrfrenceRepository()
            .setLoggedInfo([email, password, userResponse.user.name]);
        print(SharedPrfrenceRepository().getLoggedIn());
        await Get.off(() => EmailVerification());
      });
    } catch (e) {
      BotToast.showText(text: e.toString());
    } finally {
      isLoading(false);
    }
  }

  String? isValidValueUserName(String? value) {
    if (value == null || value.trim().isEmpty) return "Please enter username";
    return null;
  }

  String? isValidValueEmail(String? value) {
    if (value == null || value.trim().isEmpty) return "Please enter email";
    if (!GetUtils.isEmail(value.trim())) return "Enter a valid email";
    return null;
  }

  String? isValidValuePass(String? value) {
    if (value == null || value.isEmpty) return "Please enter password";
    if (value.length < 6) return "Password must be at least 6 characters";
    return null;
  }

  String? isConfirmPassword(String? value) {
    if (value == null || value.isEmpty) return "Please confirm your password";
    if (passwordController.text != confirmPasswordController.text)
      return "Passwords do not match";
    return null;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    usernameController.dispose();
    super.onClose();
  }
}
