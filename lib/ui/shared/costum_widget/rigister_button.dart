import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:flutter/material.dart';


class RigisterButton extends StatelessWidget {
  final VoidCallback? onTapFunc;
  final Widget child;

  const RigisterButton({
    super.key,
    required this.onTapFunc,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapFunc,
      child: Container(
        height: screenWidth(7.22),
        width: screenWidth(1.20),
        decoration: BoxDecoration(
          color: AppColor.AeroBlue3,
          border: Border.all(width: 2, color: AppColor.white),
          borderRadius: const BorderRadius.all(Radius.circular(40)),
        ),
        child: Center(child: child),
      ),
    );
  }
}

