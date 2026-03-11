import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:brain_storm/ui/shared/costum_widget/custom_text.dart';
import 'package:brain_storm/ui/shared/costum_widget/customappbar.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/login_view/login_view.dart';
import 'package:brain_storm/ui/views/main_view/profile/profileviewcontroller.dart';
import 'package:brain_storm/ui/views/reset_password_view/emailView/emailview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileView extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  const ProfileView({super.key, required this.scaffoldKey});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    controller.fetchUserStats(SharedPrfrenceRepository().getToken());

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        appBar: CustomAppBar(
          color: Colors.grey.shade100,
          scaffoldKey: scaffoldKey,
        ),
        body: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.errorMessage.isNotEmpty) {
            return Center(child: Text(controller.errorMessage.value));
          }

          final data = controller.userStats.value;
          if (data == null) {
            return const Center(child: Text("No data available"));
          }

          return ListView(
            padding: EdgeInsets.all(screenWidth(20)),
            children: [
              Center(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: screenWidth(8),
                      backgroundImage: data.moreInfo.avatarUrl.isNotEmpty
                          ? NetworkImage(data.moreInfo.avatarUrl)
                          : null,
                      backgroundColor: Colors.grey.shade300,
                      child: data.moreInfo.avatarUrl.isEmpty
                          ? Icon(
                              Icons.account_circle,
                              size: screenWidth(5),
                              color: Colors.grey,
                            )
                          : null,
                    ),
                    SizedBox(height: screenWidth(40)),
                    Text(
                      data.moreInfo.name,
                      style: TextStyle(
                        fontSize: screenWidth(17),
                        fontWeight: FontWeight.bold,
                        color: AppColor.black,
                      ),
                    ),
                    Text(
                      data.moreInfo.email,
                      style: TextStyle(
                        fontSize: screenWidth(24),
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenWidth(15)),
              _buildSectionTitle("Personal Info"),
              _infoCard([
                _buildInfoRow("ID", data.moreInfo.id.toString()),
                _buildInfoRow("Username", data.moreInfo.name),
                _buildInfoRow("Email", data.moreInfo.email),
              ]),
              SizedBox(height: screenWidth(20)),
              _buildSectionTitle("Statistics"),
              _infoCard([
                _buildInfoRow(
                    "Overall Score", data.moreInfo.overallScore.toString()),
                _buildInfoRow(
                    "Puzzles Played", data.numberOfPuzzlesPlayed.toString()),
                _buildInfoRow(
                    "Puzzles Solved", data.numberOfPuzzlesSolved.toString()),
                _buildInfoRow("Puzzles Failed",
                    data.numberOfPuzzlesFailedToSolve.toString()),
              ]),
              SizedBox(height: screenWidth(20)),
              InkWell(
                  onTap: () {
                    Get.to(() => EmailView());
                  },
                  child: _actionButton(
                      "Reset Password", AppColor.black, Colors.white)),
              SizedBox(height: screenWidth(20)),
              InkWell(
                onTap: () {
                  final token = SharedPrfrenceRepository().getToken();
                  controller.logout(token);
                  SharedPrfrenceRepository().logout();
                  Get.offAll(() => LoginView());
                  BotToast.showText(text: "log out");
                },
                child: _actionButton("log Out", AppColor.black, Colors.white,
                    borderColor: Colors.grey),
              ),
              SizedBox(height: screenWidth(20)),
              _actionButton("Delete Account", Colors.white, AppColor.red1,
                  borderColor: Colors.red),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(40)),
      child: CustomText(
        text: title,
        styleType: TextStyleType.TITLE,
      ),
    );
  }

  Widget _infoCard(List<Widget> children) {
    return Container(
      padding: EdgeInsets.all(screenWidth(20)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: screenWidth(50)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText(text: label, styleType: TextStyleType.BODY),
          CustomText(text: value, styleType: TextStyleType.BODY),
        ],
      ),
    );
  }

  Widget _actionButton(String text, Color textColor, Color bgColor,
      {Color? borderColor}) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: borderColor ?? bgColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            fontSize: screenWidth(18),
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
