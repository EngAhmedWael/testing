import 'listing_type.dart';

class PropertyModel {
  const PropertyModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.price,
    required this.listingType,
    required this.bedrooms,
    required this.bathrooms,
    required this.areaSqft,
    required this.location,
    required this.agentName,
    required this.postedDaysAgo,
    this.agentLogoUrl,
    this.isFeatured = false,
    this.isFavorite = false,
  });

  final String id;
  final String title;
  final String imageUrl;
  final double price;
  final ListingType listingType;
  final int bedrooms;
  final int bathrooms;
  final double areaSqft;
  final String location;
  final String agentName;
  final String? agentLogoUrl;
  final int postedDaysAgo;
  final bool isFeatured;
  final bool isFavorite;
}
