import 'package:flutter/material.dart';
import 'package:taskflow/app_taskflow.dart';
import 'package:taskflow/features/home/views/home_view.dart';
import 'package:taskflow/features/splash/views/splash_view.dart';
// import 'package:taskflow/features/splash/views/splash_view.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      //home: SplashView()
      //home: HomeView(),
      home: AppTaskflow()
    );
  }
}
