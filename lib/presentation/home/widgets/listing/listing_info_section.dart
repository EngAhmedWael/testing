import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'agent_badge.dart';
import 'favorite_button.dart';

/// Text area shared by every listing card (property, project, latest):
///
///   headline ................ ♥
///   subtitle
///   [stats]
///   ─────────────────────────────
///   📍 location            بواسطة
///   🕒 time ago             logo
///
/// Must be placed in a bounded-height parent (e.g. inside [Expanded]).
class ListingInfoSection extends StatelessWidget {
  const ListingInfoSection({
    super.key,
    required this.headline,
    required this.headlineStyle,
    required this.subtitle,
    required this.location,
    required this.timeAgo,
    required this.agentName,
    required this.isFavorite,
    required this.onFavoriteTap,
    this.agentLogoUrl,
    this.stats,
  });

  final String headline;
  final TextStyle headlineStyle;
  final String subtitle;
  final String location;
  final String timeAgo;
  final String agentName;
  final String? agentLogoUrl;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final Widget? stats;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.scaled(14),
        vertical: context.scaled(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  headline,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: headlineStyle,
                ),
              ),
              FavoriteButton(isFavorite: isFavorite, onTap: onFavoriteTap),
            ],
          ),
          SizedBox(height: context.scaled(2)),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.listingSubtitle,
          ),
          if (stats != null) ...[
            SizedBox(height: context.scaled(8)),
            stats!,
          ],
          const Spacer(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: _MetaLines(location: location, timeAgo: timeAgo),
              ),
              AgentBadge(agentName: agentName, logoUrl: agentLogoUrl),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaLines extends StatelessWidget {
  const _MetaLines({required this.location, required this.timeAgo});

  final String location;
  final String timeAgo;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _MetaLine(icon: Icons.location_on_rounded, text: location),
        SizedBox(height: context.scaled(6)),
        _MetaLine(icon: Icons.access_time_rounded, text: timeAgo),
      ],
    );
  }
}

class _MetaLine extends StatelessWidget {
  const _MetaLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: context.scaled(16), color: AppColors.textSecondary),
        SizedBox(width: context.scaled(4)),
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.meta,
          ),
        ),
      ],
    );
  }
}
