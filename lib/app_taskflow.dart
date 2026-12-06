import 'package:flutter/material.dart';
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
      body: Column(
        children: [
          AppBottomNavigationBar()
        ],
      ),
    );
  }
}