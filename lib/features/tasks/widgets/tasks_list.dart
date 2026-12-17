import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/app_icons.dart';
import 'package:taskflow/core/theme/text_styles.dart';
import 'package:taskflow/features/tasks/models/task.dart';
import 'package:taskflow/features/tasks/models/task_group.dart';

import 'package:intl/intl.dart';

class TasksList extends StatelessWidget {
  TasksList({super.key});

  final Task task1 = Task(
    title: "Go for a jog",
    description: "Go for a jog",
    status: "Pending",
    dueDate: DateTime(2026, 12, 10),
  );
  final Task task2 = Task(
    title: "Go for a jog 2",
    description: "Go for a jog 2",
    status: "Pending",
    dueDate: DateTime(2026, 12, 10),
  );
  final Task task3 = Task(
    title: "Go for a jog 2",
    description: "Go for a jog 2",
    status: "Completed",
    dueDate: DateTime(2026, 12, 10),
  );

  late final TaskGroup group1 = TaskGroup(
    status: 'Pending',
    tasks: [task1, task2],
  );
  late final TaskGroup group2 = TaskGroup(
    status: 'All',
    tasks: [task1, task2, task3, task1, task2, task3,task1, task2, task3, task1, task2, task3],
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      //height: double.infinity,
      decoration: BoxDecoration(
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(group2.status, style: TextStyles.sectionTitle.copyWith(color: AppColors.primary)),
            ),
            TasksGroup(group: group2),
          ],
        ),
      ),
    );
  }
}

class TasksGroup extends StatelessWidget {

  final TaskGroup group;

  const TasksGroup({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
      child: SingleChildScrollView(
        child: Column(
          children: [
            ...group.tasks.map((task) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: task.status == "Pending"
                                  ? Icon(AppIcons.pending, size: 30,)
                                  : Icon(AppIcons.completed),
                            ),
                            Text(task.title, style: TextStyles.bodyText),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        height: 50,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          DateFormat('hh:mm a').format(task.dueDate),
                          style: TextStyles.detailText,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
