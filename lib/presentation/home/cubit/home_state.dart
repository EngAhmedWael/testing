import 'package:equatable/equatable.dart';

import '../../../core/constants/app_strings.dart';
import '../../../data/models/city_model.dart';
import '../../../data/models/home_data.dart';
import '../../../data/models/listing_type.dart';
import '../../../data/models/news_model.dart';
import '../../../data/models/project_model.dart';
import '../../../data/models/promo_banner_model.dart';
import '../../../data/models/property_model.dart';
import 'home_ui_types.dart';

class HomeState extends Equatable {
  const HomeState({
    required this.status,
    required this.filters,
    required this.pageIndexes,
    required this.favoriteIds,
    required this.destination,
    this.data,
    this.errorMessage,
  });

  factory HomeState.initial() => HomeState(
        status: HomeStatus.loading,
        filters: {
          for (final type in PropertySectionType.values) type: ListingFilter.all,
        },
        pageIndexes: {for (final id in CarouselId.values) id: 0},
        favoriteIds: const {},
        destination: BottomNavDestination.home,
      );

  final HomeStatus status;
  final HomeData? data;
  final String? errorMessage;
  final Map<PropertySectionType, ListingFilter> filters;
  final Map<CarouselId, int> pageIndexes;
  final Set<String> favoriteIds;
  final BottomNavDestination destination;

  // ───────── derived values (pure, no side effects) ─────────
  String get selectedCity => data?.selectedCity ?? AppStrings.cityCairo;
  int get unreadChats => data?.unreadChats ?? 0;
  int get unreadNotifications => data?.unreadNotifications ?? 0;

  List<ProjectModel> get projects => data?.projects ?? const [];
  List<CityModel> get cities => data?.cities ?? const [];
  List<NewsModel> get news => data?.news ?? const [];

  List<PromoBannerModel> bannersFor(CarouselId id) {
    final d = data;
    if (d == null) return const [];
    return id == CarouselId.officeBanner ? d.officeBanners : d.heroBanners;
  }

  ListingFilter filterOf(PropertySectionType type) =>
      filters[type] ?? ListingFilter.all;

  /// Properties of a section after applying its current filter tab.
  List<PropertyModel> propertiesFor(PropertySectionType type) {
    final d = data;
    if (d == null) return const [];

    final source = switch (type) {
      PropertySectionType.featured => d.featuredProperties,
      PropertySectionType.apartments => d.apartments,
      PropertySectionType.villas => d.villas,
      PropertySectionType.duplex => d.duplexes,
    };

    final filter = filterOf(type);
    if (filter == ListingFilter.all) return source;
    return source.where((p) => filter.matches(p.listingType)).toList();
  }

  int pageIndexOf(CarouselId id) => pageIndexes[id] ?? 0;
  bool isFavorite(String id) => favoriteIds.contains(id);

  HomeState copyWith({
    HomeStatus? status,
    HomeData? data,
    String? errorMessage,
    Map<PropertySectionType, ListingFilter>? filters,
    Map<CarouselId, int>? pageIndexes,
    Set<String>? favoriteIds,
    BottomNavDestination? destination,
  }) {
    return HomeState(
      status: status ?? this.status,
      data: data ?? this.data,
      errorMessage: errorMessage ?? this.errorMessage,
      filters: filters ?? this.filters,
      pageIndexes: pageIndexes ?? this.pageIndexes,
      favoriteIds: favoriteIds ?? this.favoriteIds,
      destination: destination ?? this.destination,
    );
  }

  @override
  List<Object?> get props => [
        status,
        data,
        errorMessage,
        filters,
        pageIndexes,
        favoriteIds,
        destination,
      ];
}
