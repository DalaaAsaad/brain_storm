import 'package:brain_storm/ui/shared/costum_widget/custom_text.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:flutter/material.dart';

class CostumAndFieldCostum extends StatelessWidget {
  final String text;
  final String textfield;

  const CostumAndFieldCostum({
    super.key,
    required this.text,
    required this.textfield,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomText(
          text: text,
          styleType: TextStyleType.BODY,
        ),
        SizedBox(width: screenWidth(40)),
        CustomText(
          text: textfield,
          styleType: TextStyleType.BODY,
        ),
      ],
    );
  }
}
