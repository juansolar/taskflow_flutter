import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/app_icons.dart';

class AppBottomNavigationBar extends StatefulWidget {
  const AppBottomNavigationBar({super.key});

  @override
  State<AppBottomNavigationBar> createState() => _AppBottomNavigationBarState();
}

class _AppBottomNavigationBarState extends State<AppBottomNavigationBar> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40, right: 8, left: 8, bottom: 8), //Temporal
      child: Container(
        width: double.infinity,
        height: 96,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: AppColors.warning // temporal
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 12, right: 12, top: 12, bottom: 12),
          child: Row(
            children: [
              Expanded(child: OptionBar(iconOption: AppIcons.homeBar, descriptionOption: 'Home', current: true,)),
              Expanded(child: OptionBar(iconOption: AppIcons.taskBar, descriptionOption: 'Tasks', current: false,)),
              Expanded(child: OptionBar(iconOption: AppIcons.statisticsBar, descriptionOption: 'statistics', current: false,)),
              Expanded(child: OptionBar(iconOption: AppIcons.settingsBar, descriptionOption: 'Settings', current: false,)),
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

  const OptionBar({
    super.key, required this._iconOption, required this._descriptionOption, required this._current
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: (){},
      style: TextButton.styleFrom(
        foregroundColor: Colors.black,
        padding: EdgeInsets.zero
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: _current ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(50)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconTheme(data: IconThemeData(
                color: _current ? Colors.white : Colors.black,
                size: 28
              ), child: _iconOption),
              Text(_descriptionOption, style: TextStyle(color: _current ? Colors.white : Colors.black)),
            ],
        ),
      ),
    );
  }
}