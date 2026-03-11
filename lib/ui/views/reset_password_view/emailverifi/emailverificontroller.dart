import 'package:brain_storm/core/data/repository/auth_repository.dart';

import 'package:brain_storm/ui/views/login_view/login_view.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/ui/views/reset_password_view/emailView/emailview.dart';
import 'package:brain_storm/ui/views/reset_password_view/reset_password_view.dart';
import 'package:get/get.dart';

class EmailVerifiController extends GetxController {
  var isLoading = false.obs;
  var code = "".obs;

  String name = "";

  void sendAgainCode(String email) async {
    isLoading.value = true;
    final result =
        await AuthRepository().sendVerificationCode(email: email, name: ",");
    result.fold(
      (error) => BotToast.showText(text: error),
      (response) => {BotToast.showText(text: response.message)},
    );
    isLoading.value = false;
  }

  Future<void> continueChangePassword(String email) async {
    if (code.value.isEmpty) {
      BotToast.showText(text: "Please enter code");
      return;
    }

    isLoading.value = true;
    final result = await AuthRepository().sureCode(
      email: email,
      route: "resetpasswordviaemail",
      token: code.value,
    );
    result.fold(
      (error) => BotToast.showText(text: error),
      (response) {
        BotToast.showText(text: response.message);
        Get.off(() => ResetPasswordView(email: email,));
      },
    );
    isLoading.value = false;
  }
}
