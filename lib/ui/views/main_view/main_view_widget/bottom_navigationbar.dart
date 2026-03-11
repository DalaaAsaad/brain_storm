import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/views/main_view/main_view_widget/nav_item.dart';
import 'package:flutter/material.dart';

enum BottomNavigationEnum {
  HOME,
  PUZZLE,
  PROFILE,
  COMMUNITIES,
  SEARCH,
}

class CostumBottomNavigationBar extends StatelessWidget {
  final BottomNavigationEnum selected;
  final Function(BottomNavigationEnum, int) onTap;
  const CostumBottomNavigationBar(
      {super.key, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.grey.shade200,
          border: Border.all(width: 2, color: AppColor.white),
          borderRadius: BorderRadius.all(Radius.circular(40))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          NavItem(
            icons: Icons.home_outlined,
            isSelected: selected == BottomNavigationEnum.HOME,
            onTap: () {
              onTap(BottomNavigationEnum.HOME, 0);
            },
          ),
          NavItem(
              icons: Icons.people_alt,
              isSelected: selected == BottomNavigationEnum.COMMUNITIES,
              onTap: () {
                onTap(BottomNavigationEnum.COMMUNITIES, 1);
              }),
          NavItem(
              icons: Icons.add_circle_outline_rounded,
              isSelected: selected == BottomNavigationEnum.PUZZLE,
              onTap: () {
                onTap(BottomNavigationEnum.PUZZLE, 2);
              }),
          NavItem(
              icons: Icons.search,
              isSelected: selected == BottomNavigationEnum.SEARCH,
              onTap: () {
                onTap(BottomNavigationEnum.SEARCH, 3);
              }),
          NavItem(
              icons: Icons.person,
              isSelected: selected == BottomNavigationEnum.PROFILE,
              onTap: () {
                onTap(BottomNavigationEnum.PROFILE, 4);
              }),
        ],
      ),
    );
  }
}
