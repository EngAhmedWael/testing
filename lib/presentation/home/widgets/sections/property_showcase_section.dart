import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/horizontal_card_list.dart';
import '../../../shared/widgets/page_dots.dart';
import '../../../shared/widgets/section_header.dart';
import '../../cubit/home_cubit.dart';
import '../../cubit/home_state.dart';
import '../../cubit/home_ui_types.dart';
import '../listing/latest_property_card.dart';
import '../listing/listing_filter_tabs.dart';
import '../listing/vertical_property_card.dart';

enum PropertyCardStyle { vertical, horizontal }

/// Header + filter tabs + horizontal list of property cards.
/// One widget serves featured / apartments / villas / duplex.
class PropertyShowcaseSection extends StatelessWidget {
  const PropertyShowcaseSection({
    super.key,
    required this.type,
    required this.title,
    this.style = PropertyCardStyle.horizontal,
    this.carouselId,
  });

  final PropertySectionType type;
  final String title;
  final PropertyCardStyle style;

  /// When set, page dots are shown under the list.
  final CarouselId? carouselId;

  @override
  Widget build(BuildContext context) {
    final id = carouselId;

    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (p, c) =>
          p.data != c.data ||
          p.filterOf(type) != c.filterOf(type) ||
          p.favoriteIds != c.favoriteIds ||
          (id != null && p.pageIndexOf(id) != c.pageIndexOf(id)),
      builder: (context, state) {
        final cubit = context.read<HomeCubit>();
        final properties = state.propertiesFor(type);

        final isVertical = style == PropertyCardStyle.vertical;
        final listHeight = context.scaled(isVertical ? 340 : 192);
        final itemWidth = context.scaled(isVertical ? 229 : 377);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionHeader(title: title),
            SizedBox(height: context.scaled(12)),
            ListingFilterTabs(
              selected: state.filterOf(type),
              onChanged: (filter) => cubit.setFilter(type, filter),
            ),
            SizedBox(height: context.scaled(16)),
            if (properties.isEmpty)
              SizedBox(
                height: listHeight,
                child: const Center(
                  child:
                      Text(AppStrings.noResults, style: AppTextStyles.seeAll),
                ),
              )
            else
              HorizontalCardList(
                height: listHeight,
                itemWidth: itemWidth,
                itemCount: properties.length,
                onIndexChanged:
                    id == null ? null : (index) => cubit.setPageIndex(id, index),
                itemBuilder: (context, index) {
                  final property = properties[index];
                  final isFavorite = state.isFavorite(property.id);
                  void toggle() => cubit.toggleFavorite(property.id);

                  return isVertical
                      ? VerticalPropertyCard(
                          property: property,
                          isFavorite: isFavorite,
                          onFavoriteTap: toggle,
                        )
                      : LatestPropertyCard(
                          property: property,
                          isFavorite: isFavorite,
                          onFavoriteTap: toggle,
                        );
                },
              ),
            if (id != null && properties.length > 1) ...[
              SizedBox(height: context.scaled(16)),
              Center(
                child: PageDots(
                  count: properties.length,
                  index: state.pageIndexOf(id),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
