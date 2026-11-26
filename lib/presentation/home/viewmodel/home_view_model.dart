import 'package:flutter/foundation.dart';

import '../../../core/constants/app_strings.dart';
import '../../../data/models/city_model.dart';
import '../../../data/models/home_data.dart';
import '../../../data/models/listing_type.dart';
import '../../../data/models/news_model.dart';
import '../../../data/models/project_model.dart';
import '../../../data/models/promo_banner_model.dart';
import '../../../data/models/property_model.dart';
import '../../../data/repositories/home_repository.dart';
import 'home_ui_types.dart';

class HomeViewModel extends ChangeNotifier {
  HomeViewModel({required HomeRepository repository})
      : _repository = repository;

  final HomeRepository _repository;

  HomeStatus _status = HomeStatus.loading;
  HomeData? _data;
  String? _errorMessage;
  BottomNavDestination _destination = BottomNavDestination.home;

  final Map<PropertySectionType, ListingFilter> _filters = {
    for (final type in PropertySectionType.values) type: ListingFilter.all,
  };
  final Map<CarouselId, int> _pageIndexes = {
    for (final id in CarouselId.values) id: 0,
  };
  final Set<String> _favoriteIds = {};

  // ───────── state getters ─────────
  HomeStatus get status => _status;
  String? get errorMessage => _errorMessage;
  BottomNavDestination get destination => _destination;

  String get selectedCity => _data?.selectedCity ?? AppStrings.cityCairo;
  int get unreadChats => _data?.unreadChats ?? 0;
  int get unreadNotifications => _data?.unreadNotifications ?? 0;

  List<ProjectModel> get projects => _data?.projects ?? const [];
  List<CityModel> get cities => _data?.cities ?? const [];
  List<NewsModel> get news => _data?.news ?? const [];

  List<PromoBannerModel> bannersFor(CarouselId id) {
    final data = _data;
    if (data == null) return const [];
    return id == CarouselId.officeBanner ? data.officeBanners : data.heroBanners;
  }

  ListingFilter filterOf(PropertySectionType type) => _filters[type]!;

  /// Properties of a section after applying its current filter tab.
  List<PropertyModel> propertiesFor(PropertySectionType type) {
    final data = _data;
    if (data == null) return const [];

    final source = switch (type) {
      PropertySectionType.featured => data.featuredProperties,
      PropertySectionType.apartments => data.apartments,
      PropertySectionType.villas => data.villas,
      PropertySectionType.duplex => data.duplexes,
    };

    final filter = filterOf(type);
    if (filter == ListingFilter.all) return source;
    return source.where((p) => filter.matches(p.listingType)).toList();
  }

  int pageIndexOf(CarouselId id) => _pageIndexes[id]!;
  bool isFavorite(String id) => _favoriteIds.contains(id);

  // ───────── actions ─────────
  Future<void> load() async {
    _status = HomeStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final data = await _repository.fetchHomeData();
      _data = data;
      _favoriteIds
        ..clear()
        ..addAll(_initialFavorites(data));
      _status = HomeStatus.success;
    } catch (_) {
      _errorMessage = AppStrings.genericError;
      _status = HomeStatus.failure;
    }
    notifyListeners();
  }

  void setFilter(PropertySectionType type, ListingFilter filter) {
    if (_filters[type] == filter) return;
    _filters[type] = filter;

    final carousel = _carouselOf(type);
    if (carousel != null) _pageIndexes[carousel] = 0;
    notifyListeners();
  }

  void setPageIndex(CarouselId id, int index) {
    if (_pageIndexes[id] == index) return;
    _pageIndexes[id] = index;
    notifyListeners();
  }

  void toggleFavorite(String id) {
    if (!_favoriteIds.add(id)) _favoriteIds.remove(id);
    notifyListeners();
  }

  void selectDestination(BottomNavDestination destination) {
    if (_destination == destination) return;
    _destination = destination;
    notifyListeners();
  }

  // ───────── helpers ─────────
  Iterable<String> _initialFavorites(HomeData data) sync* {
    for (final p in [
      ...data.featuredProperties,
      ...data.apartments,
      ...data.villas,
      ...data.duplexes,
    ]) {
      if (p.isFavorite) yield p.id;
    }
    for (final project in data.projects) {
      if (project.isFavorite) yield project.id;
    }
  }

  CarouselId? _carouselOf(PropertySectionType type) {
    switch (type) {
      case PropertySectionType.featured:
        return null;
      case PropertySectionType.apartments:
        return CarouselId.apartments;
      case PropertySectionType.villas:
        return CarouselId.villas;
      case PropertySectionType.duplex:
        return CarouselId.duplex;
    }
  }
}
