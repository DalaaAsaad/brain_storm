import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:flutter/material.dart';

class NavItem extends StatelessWidget {
  final IconData icons;
  final bool? isSelected;
  final Function onTap;
  const NavItem(
      {super.key,
      required this.icons,
      this.isSelected = false,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTap();
      },
      child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(20)),
            // color: isSelected!
            //     ? const Color.fromARGB(255, 122, 206, 171)
            //     : AppColor.white
          ),
          child: Icon(
            icons,
            size: screenWidth(8),
            color: isSelected! ? AppColor.AeroBlue2 : AppColor.black,
          )),
    );
  }
}
