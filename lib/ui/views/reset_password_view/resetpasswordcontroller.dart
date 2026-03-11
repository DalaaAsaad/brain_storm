import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/core/data/repository/auth_repository.dart';
import 'package:brain_storm/ui/views/login_view/login_view.dart';

import 'package:dartz/dartz.dart';
import 'package:get/get.dart';

class ResetPasswordController extends GetxController {
  final AuthRepository _authRepo = AuthRepository();

  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var successMessage = ''.obs;

  Future<void> resetPassword({
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    if (password.isEmpty || confirmPassword.isEmpty) {
      errorMessage.value = "Password fields cannot be empty";
      return;
    }
    if (password != confirmPassword) {
      errorMessage.value = "Passwords do not match";
      return;
    }

    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _authRepo.sendNewPassword(
        email: email,
        password: password,
        password_confirmation: confirmPassword,
      );

      result.fold(
          (err) => {
                errorMessage.value = err,
                BotToast.showText(text: errorMessage.value)
              },
          (res) => {
                Get.snackbar("Success", "Password reset successfully!"),
                Get.off(LoginView())
              });
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
