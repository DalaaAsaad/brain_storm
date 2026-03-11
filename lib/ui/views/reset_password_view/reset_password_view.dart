import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/main_view/main_view.dart';
import 'package:brain_storm/ui/views/reset_password_view/resetpasswordcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPasswordView extends StatefulWidget {
  final String email;
  ResetPasswordView({super.key, required this.email});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final ResetPasswordController controller = Get.put(ResetPasswordController());

  final TextEditingController passwordCtrl = TextEditingController();
  final TextEditingController confirmCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey.shade200,
        body: ListView(
          children: [
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Reset Password",
                        style: TextStyle(
                          color: AppColor.black,
                          fontSize: screenWidth(10),
                          fontFamily: "AkayaKanadaka",
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: screenWidth(4)),

                  // New password
                  Row(
                    children: [
                      Icon(Icons.key_outlined,
                          size: screenWidth(10),
                          color: Color.fromARGB(255, 134, 118, 253)),
                      SizedBox(width: screenWidth(40)),
                      Text(
                        "New password",
                        style: TextStyle(
                          color: AppColor.black,
                          fontSize: screenWidth(22),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(
                        horizontal: screenWidth(40), vertical: screenWidth(27)),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextField(
                      controller: passwordCtrl,
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Enter new password",
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                              width: 2,
                              color: Color.fromARGB(255, 223, 221, 221)),
                        ),
                      ),
                    ),
                  ),

                  // Repeat password
                  Row(
                    children: [
                      Icon(Icons.repeat,
                          size: screenWidth(10),
                          color: Color.fromARGB(255, 134, 118, 253)),
                      SizedBox(width: screenWidth(40)),
                      Text(
                        "Repeat new password",
                        style: TextStyle(
                          color: AppColor.black,
                          fontSize: screenWidth(22),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(
                        horizontal: screenWidth(40), vertical: screenWidth(27)),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextField(
                      controller: confirmCtrl,
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Repeat new password",
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                              width: 2,
                              color: Color.fromARGB(255, 223, 221, 221)),
                        ),
                      ),
                    ),
                  ),

                  // Confirm button
                  Obx(() {
                    return InkWell(
                      onTap: controller.isLoading.value
                          ? null
                          : () => controller.resetPassword(
                                email: widget.email,
                                password: passwordCtrl.text.trim(),
                                confirmPassword: confirmCtrl.text.trim(),
                              ),
                      child: Container(
                        margin: EdgeInsets.symmetric(
                            horizontal: screenWidth(7),
                            vertical: screenWidth(20)),
                        height: screenWidth(8),
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                                offset: Offset(2, 5),
                                blurRadius: 4.0,
                                color: Colors.grey)
                          ],
                          color: Color.fromARGB(255, 134, 118, 253),
                          border: Border.all(width: 2, color: Colors.white),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Center(
                          child: controller.isLoading.value
                              ? CircularProgressIndicator(
                                  color: Color.fromARGB(255, 134, 118, 253))
                              : Text(
                                  "Confirm Reset",
                                  style: TextStyle(
                                    color: AppColor.black,
                                    fontSize: screenWidth(13),
                                    fontFamily: "AkayaKanadaka",
                                  ),
                                ),
                        ),
                      ),
                    );
                  }),

                  // Show messages
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
