import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/project_model.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_network_image.dart';
import 'listing_info_section.dart';
import 'pill_badge.dart';

class ProjectCard extends StatelessWidget {
  const ProjectCard({
    super.key,
    required this.project,
    required this.isFavorite,
    required this.onFavoriteTap,
    this.onTap,
  });

  final ProjectModel project;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AppCard(
        borderColor: AppColors.projectGreen,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: context.scaled(160),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppNetworkImage(url: project.imageUrl),
                  PositionedDirectional(
                    start: context.scaled(8),
                    bottom: context.scaled(8),
                    child: const PillBadge(
                      label: AppStrings.projectBadge,
                      icon: Icons.apartment_rounded,
                      backgroundColor: AppColors.projectGreen,
                      foregroundColor: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListingInfoSection(
                headline: project.title,
                headlineStyle: AppTextStyles.listingTitle,
                subtitle: project.description,
                location: project.location,
                timeAgo: Formatters.daysAgo(project.postedDaysAgo),
                agentName: project.agentName,
                agentLogoUrl: project.agentLogoUrl,
                isFavorite: isFavorite,
                onFavoriteTap: onFavoriteTap,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
