import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../data/models/property_model.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_network_image.dart';
import 'listing_labels.dart';
import 'listing_tag.dart';
import 'property_info_section.dart';

/// Image on the start side, info beside it
/// (used for latest apartments / villas / duplex).
class LatestPropertyCard extends StatelessWidget {
  const LatestPropertyCard({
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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: context.scaled(157),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppNetworkImage(url: property.imageUrl),
                  PositionedDirectional(
                    end: 0,
                    top: context.scaled(14),
                    child: ListingTag(
                      label: property.listingType.label,
                      backgroundColor: AppColors.tagGrey,
                      borderRadius: BorderRadiusDirectional.horizontal(
                        start: Radius.circular(context.scaled(12)),
                      ),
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
