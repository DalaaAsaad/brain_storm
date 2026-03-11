import 'package:brain_storm/ui/shared/costum_widget/gradientText.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/main_view/main_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class statusplayer extends StatelessWidget {
  final Color backgroundColor;
  final IconData icon;
  final String line1;
  final String line2;

  const statusplayer({
    super.key,
    required this.backgroundColor,
    required this.icon,
    required this.line1,
    required this.line2,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      width: 400,
      height: 200,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.only(start: 20, top: 10),
              child: Row(
                children: [
                  Icon(icon, size: 60, color: Colors.white),
                  SizedBox(width: 80),
                  line2 != "legend"
                      ? Container(
                          height: screenWidth(10),
                          width: screenWidth(3.5),
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 248, 233, 96),
                            border: Border.all(width: 2, color: Colors.white),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: InkWell(
                            onTap: () {
                              Get.to(MainView());
                            },
                            child: Center(
                              child: Text(
                                "again",
                                style: TextStyle(
                                  color: AppColor.black,
                                  fontSize: screenWidth(17),
                                  fontFamily: "AkayaKanadaka",
                                ),
                              ),
                            ),
                          ),
                        )
                      : Container(),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                SizedBox(width: 40),
                GradientText(
                  line1,
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                  gradient: LinearGradient(
                    colors: [Color.fromARGB(255, 248, 233, 96), Colors.white],
                  ),
                ),
                SizedBox(width: 40),
                Container(
                  height: screenWidth(10),
                  width: screenWidth(3.5),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 248, 233, 96),
                    border: Border.all(width: 2, color: Colors.white),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: InkWell(
                    onTap: () {
                      // Get.off(MainView());
                    },
                    child: Center(
                      child: Text(
                        "continue",
                        style: TextStyle(
                          color: AppColor.black,
                          fontSize: screenWidth(17),
                          fontFamily: "AkayaKanadaka",
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                SizedBox(width: 80),
                GradientText(
                  line2,
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                  gradient: LinearGradient(
                    colors: [Color.fromARGB(255, 248, 233, 96), Colors.white],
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
