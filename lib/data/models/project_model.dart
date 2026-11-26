class ProjectModel {
  const ProjectModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.location,
    required this.agentName,
    required this.postedDaysAgo,
    this.agentLogoUrl,
    this.isFavorite = false,
  });

  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String location;
  final String agentName;
  final String? agentLogoUrl;
  final int postedDaysAgo;
  final bool isFavorite;
}
