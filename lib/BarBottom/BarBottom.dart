import 'package:flutter/material.dart';
import '../Colors/AppColor.dart';
import '../Icons/IconsApp.dart';

class BarBottom extends StatefulWidget {
  const BarBottom({super.key});

  @override
  State<BarBottom> createState() => _BarBottomState();
}

class _BarBottomState extends State<BarBottom> {
  static int selectedBottomIndex = 0;
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(

      backgroundColor: AppColor.bg_bottomNavigationBar,
      selectedItemColor: AppColor.selectedItem,
      unselectedItemColor: AppColor.unselectedItem,
      type: BottomNavigationBarType.fixed,
      currentIndex: selectedBottomIndex,
      onTap: (index) {
        setState(() {
          selectedBottomIndex = index;
        });
      },
      items: [
        BottomNavigationBarItem(
          icon: Icon(IconsApp.homeButton_inOutlined),
          activeIcon: Icon(IconsApp.homeButton_inActive),
          label: "Home",
        ),

        BottomNavigationBarItem(
          icon: Icon(IconsApp.exploreButton_inOutlined),
          activeIcon: Icon(IconsApp.exploreButton_inActive),
          label: "Explore",
        ),

        BottomNavigationBarItem(
          icon: Icon(IconsApp.myCoursesButton_inOutlined),
          activeIcon: Icon(IconsApp.myCoursesButton_inActive),
          label: "My Courses",
        ),

        BottomNavigationBarItem(
          icon: Icon(IconsApp.profileButton_inOutlined),
          activeIcon: Icon(IconsApp.profileButton_inActive),
          label: "Profile",
        ),
      ],
    );
  }

}
