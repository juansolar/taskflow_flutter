import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/text_styles.dart';

class TasksWeeklyDateSelector extends StatelessWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  const TasksWeeklyDateSelector({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    final startDate = selectedDate.subtract(
      Duration(days: selectedDate.weekday % 7),
    );

    final weekDates = List.generate(7, (index) {
      return startDate.add(Duration(days: index));
    });

    final List<String> daysOfWeeks = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Row(
        children: List.generate(7, (index) {
          final date = weekDates[index];

          final isSelectedDay = DateUtils.isSameDay(date, selectedDate);

          return Expanded(
            child: GestureDetector(
              onTap: () => onDateSelected(date),
              child: Column(
                children: [
                  Text(
                    daysOfWeeks[index],
                    style: TextStyles.bodyText.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Container(
                      width: 38,
                      height: 38,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: isSelectedDay
                            ? AppColors.primary
                            : Colors.transparent,
                      ),
                      child: TextButton(
                        style: TextButton.styleFrom( padding: EdgeInsets.zero),
                        onPressed: () {print(date.day);},
                        child: Text(
                          '${date.day}',
                          style: TextStyles.bodyText.copyWith(
                            color: isSelectedDay
                                ? AppColors.fontHomeProgress
                                : AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
