import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_icons.dart';
import 'package:taskflow/core/theme/app_styles.dart';
import 'package:taskflow/core/theme/text_styles.dart';
import 'package:taskflow/features/stats/widgets/stats_status_button.dart';
import 'package:taskflow/shared/widgets/task_progress.dart';

class StatsView extends StatefulWidget {
  const StatsView({super.key});

  @override
  State<StatsView> createState() => _StatsViewState();
}

class _StatsViewState extends State<StatsView> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: AppStyles.headerPadding,
        child: Column(
          children: [
            Text("Statistics", style: TextStyles.primaryTitle,),
            SizedBox(height: 12,),
            TaskProgress(),
            Column(
              children: [
                Text(
                  "You productiviy this week",
                  style: TextStyles.sectionTitle,
                ),
                Text("Bad", style: TextStyles.bodyText),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                            StatsStatusButton(
              icon: Icons.check_circle_rounded, //cuando tengamos navegación de vetanas cambiar iconData
              tasks: '10',
              status: 'Completed',
              iconColor: Colors.green,
            ),
                        StatsStatusButton(
              icon: Icons.radio_button_unchecked, //cuando tengamos navegación de vetanas cambiar iconData
              tasks: '5',
              status: 'pending',
              iconColor: Colors.yellow,
            ),
                        StatsStatusButton(
              icon: Icons.event_busy, //cuando tengamos navegación de vetanas cambiar iconData
              tasks: '2',
              status: 'Expired',
              iconColor: Colors.red,
            ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
