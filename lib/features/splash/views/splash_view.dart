import 'package:flutter/material.dart';
import 'package:taskflow/app_taskflow.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/text_styles.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();

    if(!mounted) return;

    Future.delayed(const Duration(seconds: 2),(){
      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(builder: (context) => const AppTaskflow())
      );
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Container(
          decoration: BoxDecoration(
            //color: AppColors.background
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.background, AppColors.primaryDark]
            )
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset('assets/images/app_logo.png', height: 160,),
              Text("Taskflow", style: TextStyles.primaryTitle,)
            ],
          ),
        ),
      ),
    );
  }
}