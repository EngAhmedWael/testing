import '../../../../core/constants/app_strings.dart';
import '../../../../data/models/listing_type.dart';

extension ListingTypeLabel on ListingType {
  String get label {
    switch (this) {
      case ListingType.sale:
        return AppStrings.filterSale;
      case ListingType.rent:
        return AppStrings.filterRent;
    }
  }
}

extension ListingFilterLabel on ListingFilter {
  String get label {
    switch (this) {
      case ListingFilter.all:
        return AppStrings.filterAll;
      case ListingFilter.sale:
        return AppStrings.filterSale;
      case ListingFilter.rent:
        return AppStrings.filterRent;
    }
  }
}
