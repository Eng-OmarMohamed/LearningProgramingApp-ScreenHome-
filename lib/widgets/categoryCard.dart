import 'package:flutter/material.dart';
import '../Colors/AppColor.dart';

Widget categoryCard({
  required String title,
  required IconData icon,
  bool isSelected = false,
}){

  return AnimatedContainer(
    duration: Duration(milliseconds: 300),
    margin: EdgeInsets.only(right: 15),
    padding: EdgeInsets.symmetric(horizontal: 22),

    decoration: BoxDecoration(
      color: isSelected
          ? AppColor.allCategories_ButtonSelected
          : AppColor.allCategoriesButton_UnSelected,

      borderRadius: BorderRadius.circular(22),

      border: Border.all(
        color: isSelected
            ? AppColor.borderAllCategoriesButton_Selected
            : AppColor.borderAllCategoriesButton_UnSelected,
        width: 1.5,
      ),
    ),

    child: Row(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: AppColor.allCategories_bgCircleAvatar,
          child: Icon(
            icon,
            color: AppColor.allCategories_Icons,
          ),
        ),

        SizedBox(width: 14),

        Text(
          title,
          style: TextStyle(
            color: AppColor.allCategories_Texts,
            fontSize: 20,
          ),
        ),
      ],
    ),
  );
}