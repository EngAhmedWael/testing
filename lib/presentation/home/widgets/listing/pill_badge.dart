import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Small rounded badge with an icon: "★ مميز" / "مشروع".
class PillBadge extends StatelessWidget {
  const PillBadge({
    super.key,
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.scaled(10),
        vertical: context.scaled(4),
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(context.scaled(20)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: context.scaled(14), color: foregroundColor),
          SizedBox(width: context.scaled(4)),
          Text(
            label,
            style: AppTextStyles.badge.copyWith(color: foregroundColor),
          ),
        ],
      ),
    );
  }
}
