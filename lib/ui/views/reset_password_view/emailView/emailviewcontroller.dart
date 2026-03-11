import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/core/data/repository/auth_repository.dart';
import 'package:brain_storm/ui/views/email_verification/email_verification.dart';
import 'package:brain_storm/ui/views/reset_password_view/emailverifi/emailverifi.dart';
import 'package:get/get.dart';

class EmailViewController extends GetxController {
  final AuthRepository _authRepo = AuthRepository();

  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var successMessage = ''.obs;

  Future<void> sendVerificationCode(String email) async {
    isLoading.value = true;
    final result =
        await AuthRepository().sendverificationEmail(email: email);
    result.fold(
      (error) => BotToast.showText(text: error),
      (response) => {
        Get.snackbar("Success", response.message),
        Get.off(EmailVerifi(email: email,))
      },
    );
    isLoading.value = false;
  }
}
