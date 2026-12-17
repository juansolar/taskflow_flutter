import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/app_icons.dart';
import 'package:taskflow/core/theme/text_styles.dart';

class HomePrioritySection extends StatelessWidget {
  const HomePrioritySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: AppColors.background,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomePrioritySectionHeader(),
            HomePrioritySectionDescription(),
            HomePrioritySectionDueDate()
          ],
        ),
      ),
    );
  }
}

class HomePrioritySectionDueDate extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(AppIcons.clockIcon),
        SizedBox(width: 8,),
        Text("03 de diciembre - 19:10 pm",style: TextStyles.bodyText,)
      ],
    );
  }
}

class HomePrioritySectionDescription extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Design Landing page", style: TextStyles.sectionTitle,),
          Text("Study", style: TextStyles.subtitle,),
          Text("very important", style: TextStyles.bodyText,),
        ],
      ),
    );
  }
}

class HomePrioritySectionHeader extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          height: 36,
          width: 112,
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: Colors.white,
            border: Border.all(color: AppColors.secondaryText, width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.10),
                blurRadius: 5,
                spreadRadius: 0,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                height: 8,
                width: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.red,
                ),
              ),
              SizedBox(width: 8),
              Text("High Priority", style: TextStyles.secondaryText),
            ],
          ),
        ),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.backgroundCircles,
          ),
          child: IconButton(
            onPressed: () {},
            icon: Icon(AppIcons.review),
            iconSize: 18,
          ),
        ),
      ],
    );
  }
}
