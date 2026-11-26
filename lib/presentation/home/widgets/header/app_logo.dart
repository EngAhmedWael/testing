import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Placeholder logo. Swap the body for `SvgPicture.asset(...)` / `Image.asset(...)`
/// once the real brand asset is available.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final box = context.scaled(38);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: box,
          height: box,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(context.scaled(6)),
          ),
          child: Icon(
            Icons.home_work_rounded,
            color: AppColors.white,
            size: context.scaled(24),
          ),
        ),
        SizedBox(width: context.scaled(8)),
        const Text(AppStrings.appName, style: AppTextStyles.logo),
      ],
    );
  }
}
