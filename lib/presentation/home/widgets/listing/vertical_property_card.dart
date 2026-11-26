import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../data/models/property_model.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_network_image.dart';
import 'listing_labels.dart';
import 'listing_tag.dart';
import 'pill_badge.dart';
import 'property_info_section.dart';

/// Image on top, info below (used for "featured" properties).
class VerticalPropertyCard extends StatelessWidget {
  const VerticalPropertyCard({
    super.key,
    required this.property,
    required this.isFavorite,
    required this.onFavoriteTap,
    this.onTap,
  });

  final PropertyModel property;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AppCard(
        borderColor: AppColors.featuredBorder,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: context.scaled(150),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppNetworkImage(url: property.imageUrl),
                  PositionedDirectional(
                    end: 0,
                    bottom: 0,
                    child: ListingTag(
                      label: property.listingType.label,
                      backgroundColor: AppColors.tagYellow,
                      borderRadius: BorderRadiusDirectional.only(
                        topStart: Radius.circular(context.scaled(14)),
                      ),
                    ),
                  ),
                  if (property.isFeatured)
                    PositionedDirectional(
                      start: context.scaled(8),
                      bottom: context.scaled(8),
                      child: const PillBadge(
                        label: AppStrings.featuredBadge,
                        icon: Icons.star_rounded,
                        backgroundColor: AppColors.tagYellow,
                        foregroundColor: AppColors.textPrimary,
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: PropertyInfoSection(
                property: property,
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
