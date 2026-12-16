import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/text_styles.dart';
import 'package:taskflow/features/stats/models/daily_task_stats.dart';

class StatsWeeklySummary extends StatelessWidget {
  final List<DailyTaskStats> tasks;

  const StatsWeeklySummary({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    //Encontrar el valor maximo de toda la semana
    final maxValue = tasks.fold<int>(0, (currentMax, task) {
      final taskMax = [
        task.completed,
        task.expired,
        task.pending,
      ].reduce((a, b) => a > b ? a : b);
      return taskMax > currentMax ? taskMax : currentMax;
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 12),
          child: Text("Weekly Summary", style: TextStyles.sectionTitle),
        ),
        Container(
          padding: const EdgeInsets.only(
            top: 20,
            right: 12,
            left: 12,
            bottom: 16,
          ),

          decoration: BoxDecoration(color: AppColors.background),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ...tasks.map((task) {
                return Expanded(child: Dayly(dayly: task, maxValue: maxValue,));
              }),
            ],
          ),
        ),
      ],
    );
  }
}

class Dayly extends StatelessWidget {

  final DailyTaskStats dayly;
  final int maxValue;

  const new({super.key, required this.dayly, required this.maxValue});

  static const double maxBarHeight = 100;

  double calculateHeight(int value){

    if(maxValue == 0) return 0;

    return (value/maxValue) * maxBarHeight;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Column(
              children: [
                Container(
                  height: calculateHeight(dayly.completed),
                  width: 10,
                  color: AppColors.completed,
                ),
                Text(dayly.completed.toString()),
              ],
            ),
            Column(
              children: [
                Container(
                  height: calculateHeight(dayly.expired),
                  width: 10,
                  color: AppColors.expired,
                ),
                Text(dayly.expired.toString()),
              ],
            ),
            Column(
              children: [
                Container(
                  height: calculateHeight(dayly.pending),
                  width: 10,
                  color: AppColors.pending,
                ),
                Text(dayly.pending.toString()),
              ],
            ),
          ],
        ),
        Text(dayly.day, style: TextStyles.bodyText),
      ],
    );
  }
}
