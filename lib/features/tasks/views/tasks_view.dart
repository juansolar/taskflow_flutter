import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/app_styles.dart';
import 'package:taskflow/core/theme/text_styles.dart';
import 'package:taskflow/features/tasks/views/tasks_weeklyDateSelector.dart';
import 'package:taskflow/features/tasks/widgets/tasks_header.dart';
import 'package:taskflow/features/tasks/widgets/tasks_list.dart';

class TasksView extends StatefulWidget {
  const TasksView({super.key});

  @override
  State<TasksView> createState() => _TasksViewState();
}

class _TasksViewState extends State<TasksView> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.background
            ),
            child: Padding(
              padding: AppStyles.headerPadding,
              child: Column(
                children: [
                  TasksHeader(),
                  TasksWeeklyDateSelector(
                    selectedDate: selectedDate,
                    onDateSelected: (DateTime value) {},
                  ),
                ],
              ),
            ),
          ),
          TasksList(),
        ],
      ),
    );
  }
}
