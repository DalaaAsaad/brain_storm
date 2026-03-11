import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/email_verification/email_verification_controller.dart';
import 'package:brain_storm/ui/views/main_view/home_view/home_view.dart';
import 'package:brain_storm/ui/views/main_view/main_view.dart';
import 'package:brain_storm/ui/views/reset_password_view/emailverifi/emailverificontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class EmailVerifi extends StatelessWidget {
  final String email;
  EmailVerifi({super.key, required this.email});

  final EmailVerifiController controller = Get.put(EmailVerifiController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Obx(() {
          return Stack(
            children: [
              ListView(
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                        top: screenWidth(13), bottom: screenWidth(10)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/png/VerificationEmail.png",
                          height: screenWidth(2),
                          width: screenWidth(2),
                        ),
                        SizedBox(height: screenWidth(15)),
                        Text(
                          "Enter your code",
                          style: TextStyle(
                              color: AppColor.black1,
                              fontSize: screenWidth(27),
                              fontWeight: FontWeight.w700),
                        ),
                        SizedBox(height: screenWidth(27)),
                        Padding(
                          padding:
                              EdgeInsets.symmetric(horizontal: screenWidth(7)),
                          child: PinCodeTextField(
                            appContext: context,
                            length: 4,
                            animationType: AnimationType.fade,
                            pinTheme: PinTheme(
                              shape: PinCodeFieldShape.box,
                              borderRadius: BorderRadius.circular(10),
                              fieldHeight: screenWidth(7),
                              fieldWidth: screenWidth(9),
                              activeFillColor: AppColor.white,
                              selectedFillColor: AppColor.greyShade200,
                              inactiveFillColor: AppColor.greyShade300,
                              activeColor: AppColor.orange,
                              selectedColor: AppColor.orange,
                              inactiveColor: AppColor.gray,
                            ),
                            enableActiveFill: true,
                            onCompleted: (v) => controller.code.value = v,
                          ),
                        ),
                        InkWell(
                          onTap: () => controller.sendAgainCode(email),
                          child: Text(
                            "Send again",
                            style: TextStyle(
                              color: AppColor.black1,
                              fontSize: screenWidth(25),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(height: screenWidth(2)),
                        InkWell(
                          onTap: () => controller.continueChangePassword(email),
                          child: Container(
                            height: screenWidth(7),
                            width: screenWidth(1.3),
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                    offset: Offset(2, 10),
                                    blurRadius: 4.0,
                                    color: Colors.grey)
                              ],
                              color: const Color.fromARGB(255, 131, 199, 169),
                              border:
                                  Border.all(width: 2, color: AppColor.white),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(20)),
                            ),
                            child: const Center(child: Text("Continue")),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (controller.isLoading.value)
                const Center(child: CircularProgressIndicator()),
            ],
          );
        }),
      ),
    );
  }
}
