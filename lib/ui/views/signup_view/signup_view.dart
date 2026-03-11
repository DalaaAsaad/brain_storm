import 'package:brain_storm/ui/shared/costum_widget/costum_textfield.dart';
import 'package:brain_storm/ui/shared/costum_widget/rigister_button.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/login_view/login_view.dart';
import 'package:brain_storm/ui/views/signup_view/signup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  final formKey = GlobalKey<FormState>();
  SignController controller = Get.put(SignController());
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.AeroBlue1,
        body: ListView(
          children: [
            Stack(
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.only(top: screenWidth(1.9)),
                  child: Container(
                    height: screenWidth(0.66),
                    width: screenWidth(1),
                    decoration: BoxDecoration(
                        color: AppColor.AeroBlue2,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(60),
                            topRight: Radius.circular(60))),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.only(
                      top: screenWidth(20), start: screenWidth(20)),
                  child: Text(
                    "Signup",
                    style: TextStyle(
                        fontSize: screenWidth(8),
                        fontWeight: FontWeight.w600,
                        color: AppColor.chathamsBlue,
                        fontFamily: "AkayaKanadaka"),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.only(
                      top: screenWidth(4),
                      start: screenWidth(13),
                      bottom: screenWidth(10)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Image.asset(
                        "assets/images/png/SignupImage.png",
                        height: screenWidth(2),
                        width: screenWidth(2),
                      ),
                      Form(
                        key: formKey,
                        child: Column(
                          children: [
                            CostumTextField(
                              hintField: "Username",
                              obscureText: false,
                              textfieldControler: controller.usernameController,
                              validator: (value) =>
                                  controller.isValidValueUserName(value),
                            ),
                            CostumTextField(
                              hintField: "email@gmail.com",
                              obscureText: false,
                              textfieldControler: controller.emailController,
                              validator: (value) =>
                                  controller.isValidValueEmail(value),
                            ),
                            CostumTextField(
                              hintField: "Password",
                              obscureText: true,
                              textfieldControler: controller.passwordController,
                              validator: (value) =>
                                  controller.isValidValuePass(value),
                            ),
                            CostumTextField(
                              hintField: "Confirm Password",
                              obscureText: true,
                              textfieldControler:
                                  controller.confirmPasswordController,
                              validator: (value) =>
                                  controller.isConfirmPassword(value),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: screenWidth(5.5),
                      ),
                      RigisterButton(
                        onTapFunc: () => controller.signup(formKey),
                        child: Obx(() {
                          if (controller.isLoading.value) {
                            return const CircularProgressIndicator(
                                color: Colors.white);
                          } else {
                            return Text(
                              "Sign Up",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                                fontSize: screenWidth(26),
                              ),
                            );
                          }
                        }),
                      ),
                      SizedBox(
                        height: screenWidth(40),
                      ),
                      Container(
                        padding:
                            EdgeInsetsDirectional.only(start: screenWidth(13)),
                        height: screenWidth(8),
                        width: screenWidth(1.3),
                        child: Row(
                          children: [
                            Text(
                              "Already have an account?",
                              style: TextStyle(
                                  color: AppColor.black1,
                                  fontSize: screenWidth(26),
                                  fontWeight: FontWeight.w400),
                            ),
                            InkWell(
                              onTap: () {
                                Get.off(LoginView());
                              },
                              child: Text(
                                "Log in",
                                style: TextStyle(
                                    color: AppColor.chathamsBlue,
                                    fontSize: screenWidth(26),
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
