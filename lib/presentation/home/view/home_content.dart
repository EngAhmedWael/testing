import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/responsive/responsive.dart';
import '../cubit/home_ui_types.dart';
import '../widgets/banner/promo_banner_carousel.dart';
import '../widgets/header/home_header.dart';
import '../widgets/header/home_search_field.dart';
import '../widgets/sections/cities_section.dart';
import '../widgets/sections/news_section.dart';
import '../widgets/sections/projects_section.dart';
import '../widgets/sections/property_showcase_section.dart';

/// Scrollable body of the home screen. Content is centered and capped at
/// [Responsive.maxContentWidth] so it stays readable on tablets / desktop.
class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final sectionGap = SizedBox(height: context.scaled(36));

    final sections = <Widget>[
      const PropertyShowcaseSection(
        type: PropertySectionType.featured,
        title: AppStrings.featuredProperties,
        style: PropertyCardStyle.vertical,
      ),
      const ProjectsSection(),
      const CitiesSection(),
      const PromoBannerCarousel(carouselId: CarouselId.officeBanner),
      const PropertyShowcaseSection(
        type: PropertySectionType.apartments,
        title: AppStrings.latestApartments,
        carouselId: CarouselId.apartments,
      ),
      const PropertyShowcaseSection(
        type: PropertySectionType.villas,
        title: AppStrings.latestVillas,
        carouselId: CarouselId.villas,
      ),
      const PropertyShowcaseSection(
        type: PropertySectionType.duplex,
        title: AppStrings.latestDuplex,
        carouselId: CarouselId.duplex,
      ),
      const NewsSection(),
    ];

    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const HomeHeader(),
              SizedBox(height: context.scaled(12)),
              // TODO(search): navigate to the search screen on submit.
              const HomeSearchField(),
              SizedBox(height: context.scaled(16)),
              const PromoBannerCarousel(carouselId: CarouselId.heroBanner),
              sectionGap,
              for (final section in sections) ...[section, sectionGap],
            ],
          ),
        ),
      ),
    );
  }
}
