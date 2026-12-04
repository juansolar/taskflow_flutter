import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/text_styles.dart';
import 'package:taskflow/features/home/widgets/home_header.dart';
import 'package:taskflow/features/home/widgets/home_priority_section.dart';
import 'package:taskflow/features/home/widgets/home_progress.dart';
import 'package:taskflow/features/home/widgets/home_task_filters.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: AppColors.homeBackgroundGradient
          )
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 60, left: 16, right: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              HomeHeader(),
              Text("Let's Make \nToday Productive", style: TextStyles.primaryTitle,textAlign: TextAlign.start),
              HomeProgress(),
              HomeTaskFilters(),
              HomePrioritySection()
            ],
          ),
        ),
      ),
    );
  }
}