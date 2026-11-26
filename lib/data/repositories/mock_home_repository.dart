import '../../core/constants/app_strings.dart';
import '../models/city_model.dart';
import '../models/home_data.dart';
import '../models/listing_type.dart';
import '../models/news_model.dart';
import '../models/project_model.dart';
import '../models/promo_banner_model.dart';
import '../models/property_model.dart';
import 'home_repository.dart';

/// Demo data only. Replace with a real (API) implementation of
/// [HomeRepository] - the ViewModel and UI won't need to change.
class MockHomeRepository implements HomeRepository {
  const MockHomeRepository();

  @override
  Future<HomeData> fetchHomeData() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));

    return HomeData(
      selectedCity: AppStrings.cityCairo,
      unreadChats: 5,
      unreadNotifications: 2,
      heroBanners: _banners(
        prefix: 'hero',
        title: 'منزل احلامك الآن متوفر',
        images: [_Img.living, _Img.apartment, _Img.interior, _Img.villa],
      ),
      officeBanners: _banners(
        prefix: 'office',
        title: 'مكتبك لازم يكون انيق',
        images: [_Img.office, _Img.tower, _Img.office, _Img.tower],
      ),
      featuredProperties: _properties(
        prefix: 'featured',
        title: 'شقة سكنية للبيع تشطيب سوبر ...',
        images: [_Img.living, _Img.interior, _Img.apartment, _Img.villa],
        featured: true,
      ),
      projects: List.generate(
        4,
        (i) => ProjectModel(
          id: 'project_$i',
          title: 'كمبوند الشيخ زايد',
          description: 'شقق سكنية فاخرة ومطاعم تجار...',
          imageUrl: [_Img.tower, _Img.buildings, _Img.villaPool, _Img.tower][i],
          location: 'الشيخ زايد الجيزة',
          agentName: 'Gold Square',
          postedDaysAgo: 4,
          isFavorite: true,
        ),
      ),
      cities: const [
        CityModel(
          id: 'cairo',
          name: 'القاهرة',
          imageUrl: _Img.cairo,
          saleCount: 505,
          rentCount: 1002,
        ),
        CityModel(
          id: 'giza',
          name: 'الجيزة',
          imageUrl: _Img.pyramids,
          saleCount: 505,
          rentCount: 1002,
        ),
        CityModel(
          id: 'alex',
          name: 'الإسكندرية',
          imageUrl: _Img.buildings,
          saleCount: 320,
          rentCount: 640,
        ),
        CityModel(
          id: 'sharqia',
          name: 'الشرقية',
          imageUrl: _Img.villaPool,
          saleCount: 210,
          rentCount: 380,
        ),
      ],
      apartments: _properties(
        prefix: 'apt',
        title: 'شقة سكنية للبيع تشطيب سوبر ...',
        images: [_Img.interior, _Img.apartment, _Img.living, _Img.interior],
      ),
      villas: _properties(
        prefix: 'villa',
        title: 'فيلا سكنية للبيع تشطيب سوبر ...',
        images: [_Img.villa, _Img.villaPool, _Img.villa, _Img.villaPool],
      ),
      duplexes: _properties(
        prefix: 'duplex',
        title: 'دوبلكس للبيع تشطيب سوبر ...',
        images: [_Img.apartment, _Img.living, _Img.interior, _Img.apartment],
      ),
      news: List.generate(
        4,
        (i) => NewsModel(
          id: 'news_$i',
          title: 'أحدث سوق إيجي',
          description:
              'هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى،',
          imageUrl: [_Img.keys, _Img.houseModel, _Img.keys, _Img.houseModel][i],
        ),
      ),
    );
  }

  List<PromoBannerModel> _banners({
    required String prefix,
    required String title,
    required List<String> images,
  }) {
    return [
      for (var i = 0; i < images.length; i++)
        PromoBannerModel(
          id: '${prefix}_$i',
          title: title,
          subtitle:
              'مشروع كمبوند الشيخ زايد اكثر من 200 شقة ومحل في انتظارك',
          imageUrl: images[i],
          buttonLabel: AppStrings.contactNow,
        ),
    ];
  }

  List<PropertyModel> _properties({
    required String prefix,
    required String title,
    required List<String> images,
    bool featured = false,
  }) {
    return [
      for (var i = 0; i < images.length; i++)
        PropertyModel(
          id: '${prefix}_$i',
          title: title,
          imageUrl: images[i],
          price: 4000000,
          // Mix of sale / rent so the filter tabs have something to filter.
          listingType: i == 2 ? ListingType.rent : ListingType.sale,
          bedrooms: 10,
          bathrooms: 5,
          areaSqft: 8725,
          location: 'الشيخ زايد الجيزة',
          agentName: 'Gold Square',
          postedDaysAgo: 4,
          isFeatured: featured,
          isFavorite: true,
        ),
    ];
  }
}

abstract final class _Img {
  static const _base = 'https://images.unsplash.com/';
  static const _query = '?auto=format&fit=crop&w=900&q=70';

  static const living = '${_base}photo-1586023492125-27b2c045efd7$_query';
  static const apartment = '${_base}photo-1560448204-e02f11c3d0e2$_query';
  static const interior = '${_base}photo-1502672260266-1c1ef2d93688$_query';
  static const villa = '${_base}photo-1564013799919-ab600027ffc6$_query';
  static const villaPool = '${_base}photo-1512917774080-9991f1c4c750$_query';
  static const buildings = '${_base}photo-1545324418-cc1a3fa10c00$_query';
  static const tower = '${_base}photo-1486406146926-c627a92ad1ab$_query';
  static const office = '${_base}photo-1497366216548-37526070297c$_query';
  static const cairo = '${_base}photo-1572252009286-268acec5ca0a$_query';
  static const pyramids = '${_base}photo-1539650116574-8efeb43e2750$_query';
  static const keys = '${_base}photo-1560518883-ce09059eeffa$_query';
  static const houseModel = '${_base}photo-1582407947304-fd86f028f716$_query';
}
