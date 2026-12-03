import 'dart:math';

import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/app_icons.dart';
import 'package:taskflow/core/theme/text_styles.dart';
import 'package:taskflow/features/home/widgets/home_visual_progress.dart';

class HomeProgress extends StatefulWidget {
  const HomeProgress({super.key});

  @override
  State<HomeProgress> createState() => _HomeProgressState();
}

class _HomeProgressState extends State<HomeProgress> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.backgroundProgress,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 12, bottom: 12, right: 2, left: 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Today's Progress", style: TextStyles.sectionTitleProgress,),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                VisualProgress(porcentaje: 0.7),
                Text("|"),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    statRow("15","Total Task"),
                    statRow("10","Completed Task"),
                    statRow("5","Pending Task"),
                  ]
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Row statRow(String amount, String description) {

    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.backgroundTask
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: AppIcons.task,
          )
        ),
        SizedBox(width: 8,),
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(amount, style: TextStyle(color: AppColors.fontProgress, fontSize: 12, fontWeight: FontWeight.w400),), 
              Text(description, style: TextStyle(color: AppColors.fontProgress, fontSize: 8, fontWeight: FontWeight.w200),)
            ]
          ),
        ),
      ],
    );
  }
}
