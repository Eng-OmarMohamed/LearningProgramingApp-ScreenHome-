import 'package:flutter/material.dart';
import '../Colors/AppColor.dart';
import '../Icons/IconsApp.dart';
import 'infoItem.dart';

Widget courseCard({
  required String title,
  required String subtitle,
  required String lessons,
  required String duration,
  required String rating,
  required IconData icon,
  required Color color,
}) {
  return Container(
    padding: EdgeInsets.all(18),

    decoration: BoxDecoration(
      color: AppColor.bg_CourseCard,
      borderRadius: BorderRadius.circular(28),

      border: Border.all(
        color: AppColor.courseCard_border,
      ),
    ),

    child: Row(
      children: [
        Container(
          height: 120,
          width: 120,

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),

            gradient: LinearGradient(
              colors: [
                color.withOpacity(.9),
                AppColor.courseGradient_End,
              ],
            ),
          ),

          child: Icon(
            icon,
            color: AppColor.courseImage_Icon,
            size: 55,
          ),
        ),

        const SizedBox(width: 18),

        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Spacer(),

                  GestureDetector(
                    onTap: () {},

                    child: Icon(
                     IconsApp.myCoursesButton_inOutlined,
                      color: AppColor.courseIcon,
                    ),
                  ),
                ],
              ),

              Text(
                title,
                style: TextStyle(
                  color: AppColor.text_courseTitle,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

               SizedBox(height: 10),

              Text(
                subtitle,
                style:  TextStyle(
                  color: AppColor.text_courseSubtitle,
                  fontSize: 15,
                ),
              ),

              SizedBox(height: 18),

              Wrap(
                spacing: 12,
                runSpacing: 8,
                // Calling Class InfoItem
                children: [
                  infoItem(
                    icon: Icons.play_circle_outline,
                    text: lessons,
                  ),

                  infoItem(
                    icon: Icons.access_time,
                    text: duration,
                  ),

                  infoItem(
                    icon: Icons.star,
                    text: rating,
                    iconColor: Colors.orange,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}