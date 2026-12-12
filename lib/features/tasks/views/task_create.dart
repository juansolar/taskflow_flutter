import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/app_icons.dart';
import 'package:taskflow/core/theme/app_styles.dart';
import 'package:taskflow/core/theme/text_styles.dart';
import 'package:taskflow/shared/widgets/task_schedule_field.dart';

class TaskCreate extends StatefulWidget {
  const new({super.key});

  @override
  State<TaskCreate> createState() => _TaskCreateState();
}

class _TaskCreateState extends State<TaskCreate> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 120,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.primary
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 60),
            child: Text("Add New Task", style: TextStyles.primaryTitle.copyWith(color: Colors.white)),
          ),
        ),
        Form(
          key: _formKey,
          child: Padding(
            padding: AppStyles.generalPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Task Title", style: TextStyles.sectionTitle),
                TextFormField(
                  style: TextStyles.bodyText,
                  decoration: InputDecoration(
                    
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: AppColors.background,
                    hint: Text("Task Title")
                  ),
                  autovalidateMode: AutovalidateMode.onUnfocus,
                  validator: (value) {
                    return (value == null || value.isEmpty)
                        ? "please enter some text"
                        : null;
                  },
                ),
                TaskScheduleField(),
                TextField(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

