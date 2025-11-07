class Area {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final int propertiesCount;
  final double growthPercentage;
  final List<String> features;
  final String? placeId;
  final String? formattedAddress;

  const Area({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.propertiesCount,
    required this.growthPercentage,
    required this.features,
    this.placeId,
    this.formattedAddress,
  });

  factory Area.fromJson(Map<String, dynamic> json) {
    return Area(
      id: json["_id"] ?? "",
      name: json["name"] ?? "",
      description: json["description"] ?? "",
      imageUrl: json["coverImage"]?["url"] ?? "",
      propertiesCount: json["propertiesCount"] ?? 0,
      growthPercentage: (json["growthRate"] ?? 0).toDouble(),
      features: List<String>.from(json["features"] ?? []),
      placeId: json["location"]?["place_id"],
      formattedAddress: json["location"]?["formatted_address"],
    );
  }
}
