enum ListingType { sale, rent }

enum ListingFilter {
  all,
  sale,
  rent;

  bool matches(ListingType type) {
    switch (this) {
      case ListingFilter.all:
        return true;
      case ListingFilter.sale:
        return type == ListingType.sale;
      case ListingFilter.rent:
        return type == ListingType.rent;
    }
  }
}
