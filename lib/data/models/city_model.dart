class CityModel {
  const CityModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.saleCount,
    required this.rentCount,
  });

  final String id;
  final String name;
  final String imageUrl;
  final int saleCount;
  final int rentCount;
}
