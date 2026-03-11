import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SideItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Function onTap;
  final bool? needClose;
  const SideItem(
      {super.key,
      required this.icon,
      required this.title,
      required this.onTap,
      this.needClose = true});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTap();
        if (needClose!) Get.back();
      },
      child: Padding(
        padding: EdgeInsetsDirectional.only(
            start: screenWidth(20), bottom: screenWidth(20)),
        child: Row(
          children: [
            Icon(
              icon,
              size: screenWidth(13),
              color: AppColor.black,
            ),
            SizedBox(width: screenWidth(13)),
            Text(
              title,
              style:
                  TextStyle(fontSize: screenWidth(20), color: AppColor.black),
            )
          ],
        ),
      ),
    );
  }
}
