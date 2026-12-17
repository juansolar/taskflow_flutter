import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/app_icons.dart';

class AppBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(), //Temporal
      child: Container(
        width: double.infinity,
        height: 96,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: AppColors.background, // temporal
        ),
        child: Padding(
          padding: const EdgeInsets.only(
            left: 16,
            right: 16,
            top: 12,
            bottom: 12,
          ),
          child: Row(
            children: [
              Expanded(
                child: OptionBar(
                  iconOption: Icon(AppIcons.homeBar),
                  descriptionOption: 'Home',
                  current: currentIndex == 0,
                  onTap: () => onTap(0),
                ),
              ),
              Expanded(
                child: OptionBar(
                  iconOption: Icon(AppIcons.task),
                  descriptionOption: 'Tasks',
                  current: currentIndex == 1,
                  onTap: () => onTap(1),
                ),
              ),
              Expanded(
                child: OptionBar(
                  iconOption: Icon(AppIcons.statisticsBar),
                  descriptionOption: 'statistics',
                  current: currentIndex == 2,
                  onTap: () => onTap(2),
                ),
              ),
              Expanded(
                child: OptionBar(
                  iconOption: Icon(AppIcons.settingsBar),
                  descriptionOption: 'Settings',
                  current: currentIndex == 3,
                  onTap: () => onTap(3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OptionBar extends StatelessWidget {
  final Icon _iconOption;
  final String _descriptionOption;
  final bool _current;

  final VoidCallback onTap;

  const OptionBar({
    super.key,
    required this._iconOption,
    required this._descriptionOption,
    required this._current,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: Colors.black,
        padding: EdgeInsets.zero,
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: _current ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconTheme(
              data: IconThemeData(
                color: _current ? Colors.white : Colors.black,
                size: 28,
              ),
              child: _iconOption,
            ),
            Text(
              _descriptionOption,
              style: TextStyle(color: _current ? Colors.white : Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
