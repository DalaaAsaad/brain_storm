import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/reset_password_view/emailView/emailviewcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EmailView extends StatelessWidget {
  EmailView({super.key});

  final TextEditingController emailController = TextEditingController();
  final EmailViewController controller = Get.put(EmailViewController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 102, 179, 147),
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth(30),
            vertical: screenWidth(20),
          ),
          child: Column(
            children: [
              SizedBox(height: screenWidth(20)),
              Text(
                "Enter your email to receive a confirmation link",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: screenWidth(18),
                  color: AppColor.white,
                ),
              ),
              SizedBox(height: screenWidth(20)),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Enter your email",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: screenWidth(20)),
              Obx(() {
                return SizedBox(
                  width: double.infinity,
                  height: screenWidth(8),
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : () => controller
                            .sendVerificationCode(emailController.text.trim()),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.chathamsBlue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            "Confirm Email",
                            style: TextStyle(
                              fontSize: screenWidth(18),
                              color: Colors.white,
                            ),
                          ),
                  ),
                );
              }),
              SizedBox(height: screenWidth(20)),
              Obx(() {
                if (controller.errorMessage.isNotEmpty) {
                  return Text(
                    controller.errorMessage.value,
                    style: const TextStyle(color: Colors.red),
                  );
                } else if (controller.successMessage.isNotEmpty) {
                  return Text(
                    controller.successMessage.value,
                    style: const TextStyle(color: Colors.white),
                  );
                }
                return const SizedBox.shrink();
              }),
            ],
          ),
        ),
      ),
    );
  }
}
