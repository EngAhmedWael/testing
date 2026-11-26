import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../shared/widgets/app_network_image.dart';

/// "بواسطة" + circular agent logo (falls back to initials).
class AgentBadge extends StatelessWidget {
  const AgentBadge({super.key, required this.agentName, this.logoUrl});

  final String agentName;
  final String? logoUrl;

  @override
  Widget build(BuildContext context) {
    final size = context.scaled(40);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(AppStrings.byAgent, style: AppTextStyles.agentLabel),
        SizedBox(height: context.scaled(2)),
        Container(
          width: size,
          height: size,
          clipBehavior: Clip.antiAlias,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border),
          ),
          child: logoUrl != null
              ? AppNetworkImage(url: logoUrl!)
              : Text(
                  Formatters.initials(agentName),
                  style: AppTextStyles.agentInitials,
                ),
        ),
      ],
    );
  }
}
