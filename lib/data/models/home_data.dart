import 'city_model.dart';
import 'news_model.dart';
import 'project_model.dart';
import 'promo_banner_model.dart';
import 'property_model.dart';

/// Everything the home screen needs, returned by [HomeRepository].
class HomeData {
  const HomeData({
    required this.selectedCity,
    required this.unreadChats,
    required this.unreadNotifications,
    required this.heroBanners,
    required this.officeBanners,
    required this.featuredProperties,
    required this.projects,
    required this.cities,
    required this.apartments,
    required this.villas,
    required this.duplexes,
    required this.news,
  });

  final String selectedCity;
  final int unreadChats;
  final int unreadNotifications;
  final List<PromoBannerModel> heroBanners;
  final List<PromoBannerModel> officeBanners;
  final List<PropertyModel> featuredProperties;
  final List<ProjectModel> projects;
  final List<CityModel> cities;
  final List<PropertyModel> apartments;
  final List<PropertyModel> villas;
  final List<PropertyModel> duplexes;
  final List<NewsModel> news;
}
