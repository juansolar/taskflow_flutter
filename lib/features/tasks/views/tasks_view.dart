import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/text_styles.dart';
import 'package:taskflow/features/tasks/widgets/tasks_header.dart';

class TasksView extends StatefulWidget {
  const TasksView({super.key});

  @override
  State<TasksView> createState() => _TasksViewState();
}

class _TasksViewState extends State<TasksView> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 60, right: 16, left: 16),
      child: Column(
        children: [
          TasksHeader()
        ],
      ),
    );
  }
}