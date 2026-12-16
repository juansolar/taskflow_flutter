import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/app_icons.dart';
import 'package:taskflow/core/theme/app_styles.dart';
import 'package:taskflow/core/theme/text_styles.dart';
import 'package:taskflow/features/settings/widgets/settings_option.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool isDarkMode = false;
  bool activeNotifications = true;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: AppStyles.headerPadding,
        child: Column(
          children: [
            Text("Settings", style: TextStyles.sectionTitle),
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 20, bottom: 50),
              child: Row(
                children: [
                  ClipOval(
                    child: Image.asset(
                      height: 80,
                      "assets/images/hombre.png",
                      fit: BoxFit.cover,
                    ),
                  ),
                  Text("Juansolar", style: TextStyles.sectionTitle),
                ],
              ),
            ),
            SettingsOption(
              isActive: isDarkMode,
              onChanged: (value) => setState(() => isDarkMode = value),
              icon: AppIcons.themeIcon,
              titleOption: 'Dark Mode',
            ),
            SizedBox(height: 1),
            SettingsOption(
              isActive: activeNotifications,
              onChanged: ((value) =>
                  setState(() => activeNotifications = value)),
              icon: AppIcons.alerts,
              titleOption: 'Notifications',
            ),
          ],
        ),
      ),
    );
  }
}
