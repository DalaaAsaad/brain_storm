import 'package:brain_storm/ui/shared/costum_widget/costum_textfield.dart';
import 'package:brain_storm/ui/shared/costum_widget/rigister_button.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/reset_password_view/emailView/emailview.dart';
import 'package:brain_storm/ui/views/login_view/login_controller.dart';
import 'package:brain_storm/ui/views/reset_password_view/reset_password_view.dart';
import 'package:brain_storm/ui/views/signup_view/signup_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final formKey = GlobalKey<FormState>();
  final LoginControlller controller = Get.put(LoginControlller());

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
                  padding: EdgeInsetsDirectional.only(top: screenWidth(2.05)),
                  child: Container(
                    height: screenWidth(0.66),
                    width: screenWidth(1.00),
                    decoration: BoxDecoration(
                      color: AppColor.AeroBlue2,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(60),
                        topRight: Radius.circular(60),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.only(
                    top: screenWidth(20.22),
                    start: screenWidth(20.22),
                  ),
                  child: Text(
                    "Login",
                    style: TextStyle(
                      fontSize: screenWidth(8.22),
                      fontWeight: FontWeight.w600,
                      color: AppColor.chathamsBlue,
                      fontFamily: "AkayaKanadaka",
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.only(
                    top: screenWidth(5.13),
                    start: screenWidth(30.7),
                    bottom: screenWidth(10.27),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/images/png/LoginImage.png",
                        height: screenWidth(2),
                        width: screenWidth(2),
                      ),
                      Form(
                        key: formKey,
                        child: Column(
                          children: [
                            CostumTextField(
                              hintField: "email@gmail.com",
                              obscureText: false,
                              textfieldControler: controller.emailController,
                              validator: (value) =>
                                  controller.isValidValueUserName(value),
                            ),
                            CostumTextField(
                              hintField: "password",
                              obscureText: true,
                              textfieldControler:
                                  controller.passwordController,
                              validator: (value) =>
                                  controller.isValidValuePass(value),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.only(
                          end: screenWidth(2.42),
                          top: screenWidth(30),
                          bottom: screenWidth(10),
                        ),
                        child: InkWell(
                          onTap: () {
                            Get.off(() =>  EmailView());
                          },
                          child: Text(
                            "Forget Password?",
                            style: TextStyle(
                              color: AppColor.ChelseaGem,
                              fontSize: screenWidth(20.22),
                              fontWeight: FontWeight.w700,
                              fontFamily: "AkayaKanadaka",
                            ),
                          ),
                        ),
                      ),
                    
                      RigisterButton(
                        onTapFunc: () => controller.login(formKey),
                        child: Obx(() {
                          if (controller.isLoading.value) {
                            return const CircularProgressIndicator(
                              color: Colors.white,
                            );
                          } else {
                            return  Text(
                              "Log in",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: screenWidth(20.22),
                              ),
                            );
                          }
                        }),
                      ),
                      SizedBox(height: screenWidth(8.22)),
                      Container(
                        padding: EdgeInsetsDirectional.only(
                          start: screenWidth(15),
                        ),
                        height: screenWidth(8.22),
                        width: screenWidth(1.37),
                        child: Row(
                          children: [
                            Text(
                              "Don’t you have an account?",
                              style: TextStyle(
                                color: AppColor.black1,
                                fontSize: screenWidth(27.4),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Get.off(() => const SignupView());
                              },
                              child: Text(
                                " Signup",
                                style: TextStyle(
                                  color: AppColor.chathamsBlue,
                                  fontSize: screenWidth(27.4),
                                  fontWeight: FontWeight.w700,
                                ),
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
