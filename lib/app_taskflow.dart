import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/features/home/views/home_view.dart';
import 'package:taskflow/features/settings/views/settings_view.dart';
import 'package:taskflow/features/stats/views/stats_view.dart';
import 'package:taskflow/features/tasks/views/task_create.dart';
import 'package:taskflow/features/tasks/views/tasks_view.dart';
import 'package:taskflow/shared/widgets/app_bottom_navigation_bar.dart';

class AppTaskflow extends StatefulWidget {
  const AppTaskflow({super.key});

  @override
  State<AppTaskflow> createState() => _AppTaskflowState();
}

class _AppTaskflowState extends State<AppTaskflow> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: AppColors.homeBackgroundGradient,
          ),
        ),
        child: Column(
          children: [
            //HomeView(),
            //TasksView(),
            //TaskCreate(),
            //StatsView(),
            SettingsView()
            //AppBottomNavigationBar()
          ],
        ),
      ),
    );
  }
}
