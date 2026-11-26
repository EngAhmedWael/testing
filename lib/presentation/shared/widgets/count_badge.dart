import 'package:flutter/material.dart';

import '../../../core/responsive/responsive.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

/// Icon with a small red counter in the bottom corner.
class BadgedIcon extends StatelessWidget {
  const BadgedIcon({super.key, required this.icon, this.count = 0, this.onTap});

  final IconData icon;
  final int count;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final badgeSize = context.scaled(16);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Icon(icon, size: context.scaled(30), color: AppColors.textPrimary),
          if (count > 0)
            PositionedDirectional(
              start: -context.scaled(4),
              bottom: -context.scaled(2),
              child: Container(
                width: badgeSize,
                height: badgeSize,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.badgeRed,
                  shape: BoxShape.circle,
                ),
                child: Text('$count', style: AppTextStyles.badgeCount),
              ),
            ),
        ],
      ),
    );
  }
}
