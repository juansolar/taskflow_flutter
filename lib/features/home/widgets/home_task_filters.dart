import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/text_styles.dart';

class HomeTaskFilters extends StatelessWidget {
  const HomeTaskFilters({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Today's Tasks", style: TextStyles.sectionTitle,),
            TextButton(onPressed: (){}, child: Text("View All", style: TextStyle(color: AppColors.fontHomeFilter),))
          ],
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              TaskStatus(amount: "12", description: "To Do",),
              TaskStatus(amount: "8", description: "In Progress",),
              TaskStatus(amount: "2", description: "In review",)
            ],
          ),
        )
      ],
      
    );
  }
}

class TaskStatus extends StatelessWidget {

  final String? _amount;
  final String? _description;
  
  const TaskStatus({super.key, required this._amount, required this._description});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: (){},
      style: TextButton.styleFrom(
        padding: EdgeInsets.only(right: 12),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: AppColors.secondary
        ),
        child: Padding(
          padding: const EdgeInsets.only(right: 2, left: 4, bottom: 4, top: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                constraints: BoxConstraints(
                  minWidth: 32,
                  minHeight: 32,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  // shape: BoxShape.circle,
                  borderRadius: BorderRadius.circular(50),
                  color: AppColors.background
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(_amount!, style: TextStyle(color: AppColors.fontHomeFilter),),
                )
                ),
              Padding(
                padding: const EdgeInsets.only(right: 8, left: 8),
                child: Text(_description!, style: TextStyle(color: AppColors.fontHomeProgress)),
              )
            ],
          ),
        ),
      ),
    );
  }
}