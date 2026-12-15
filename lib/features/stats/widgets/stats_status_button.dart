import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/text_styles.dart';
import 'package:taskflow/features/tasks/models/task.dart';

class StatsStatusButton extends StatefulWidget {
  final IconData icon;
  final String tasks;
  final String status;
  final Color iconColor;

  const StatsStatusButton({
    super.key,
    required this.icon,
    required this.tasks,
    required this.status,
    required this.iconColor,
  });

  @override
  State<StatsStatusButton> createState() => _StatsStatusButtonState();
}

class _StatsStatusButtonState extends State<StatsStatusButton> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            fixedSize: const Size(110, 120),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(30),
            ),
            padding: const EdgeInsets.only(
              top: 12,
              bottom: 12,
              left: 16,
              right: 16,
            ),
          ),
          child: Column(
            children: [
              Icon(widget.icon, size: 30, color: widget.iconColor),
              Text(widget.tasks, style: TextStyles.principalText),
              Text(
                widget.status,
                style: TextStyles.detailText.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
