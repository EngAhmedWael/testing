import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/property_model.dart';
import 'listing_info_section.dart';
import 'property_stats_row.dart';

/// Maps a [PropertyModel] onto the shared [ListingInfoSection].
class PropertyInfoSection extends StatelessWidget {
  const PropertyInfoSection({
    super.key,
    required this.property,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  final PropertyModel property;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return ListingInfoSection(
      headline: Formatters.price(property.price),
      headlineStyle: AppTextStyles.price,
      subtitle: property.title,
      stats: PropertyStatsRow(
        bedrooms: property.bedrooms,
        bathrooms: property.bathrooms,
        areaSqft: property.areaSqft,
      ),
      location: property.location,
      timeAgo: Formatters.daysAgo(property.postedDaysAgo),
      agentName: property.agentName,
      agentLogoUrl: property.agentLogoUrl,
      isFavorite: isFavorite,
      onFavoriteTap: onFavoriteTap,
    );
  }
}
