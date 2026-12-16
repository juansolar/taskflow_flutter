import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/app_icons.dart';
import 'package:taskflow/core/theme/text_styles.dart';

class SettingsOption extends StatelessWidget {

  final IconData icon;
  final String titleOption;
  final bool isActive;
  final ValueChanged<bool> onChanged;

  const SettingsOption({
    super.key,
    required this.isActive,
    required this.onChanged,
    required this.icon, required this.titleOption,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(child: Icon(icon, size: 30)),
          Expanded(
            flex: 2,
            child: Text(titleOption, style: TextStyles.bodyText),
          ),
          Expanded(
            child: Switch(
              value: isActive,
              activeThumbColor: Colors.white,
              activeTrackColor: AppColors.primary,
              inactiveThumbColor: Colors.black,
              inactiveTrackColor: AppColors.primary,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
