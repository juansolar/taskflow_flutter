import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/app_icons.dart';
import 'package:taskflow/core/theme/text_styles.dart';
import 'package:taskflow/shared/widgets/visual_progress.dart';

class TaskProgress extends StatefulWidget {
  const TaskProgress({super.key});

  @override
  State<TaskProgress> createState() => _TaskProgressState();
}

class _TaskProgressState extends State<TaskProgress> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.backgroundHomeProgress,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 12, bottom: 12, right: 2, left: 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Current Progress", style: TextStyles.sectionTitleProgress,),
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
            color: AppColors.backgroundHomeTask
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(AppIcons.task, color: Colors.white, size: 20),
          )
        ),
        SizedBox(width: 8,),
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(amount, style: TextStyle(color: AppColors.fontHomeProgress, fontSize: 12, fontWeight: FontWeight.w400),), 
              Text(description, style: TextStyle(color: AppColors.fontHomeProgress, fontSize: 8, fontWeight: FontWeight.w200),)
            ]
          ),
        ),
      ],
    );
  }
}
