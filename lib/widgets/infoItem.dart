import 'package:flutter/material.dart';
import '../Colors/AppColor.dart';

Widget infoItem({
  required IconData icon,
  required String text,
  Color iconColor = AppColor.IconInfo_Item,
}) {
  return GestureDetector(
    onTap: () {},

    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: iconColor,
          size: 20,
        ),

        const SizedBox(width: 5),

        Text(
          text,
          style: const TextStyle(
            color: AppColor.textInfo_Item,
            fontSize: 14,
          ),
        ),
      ],
    ),
  );
}