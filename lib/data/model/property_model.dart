// property_model.dart

class PropertyImage {
  final String id;
  final String url;
  final String? name;

  PropertyImage({required this.id, required this.url, this.name});

  factory PropertyImage.fromJson(Map<String, dynamic> j) => PropertyImage(
    id: j['_id']?.toString() ?? '',
    url: j['url']?.toString() ?? '',
    name: j['name']?.toString(),
  );
}

class PropertyLocation {
  final String? placeId;
  final String? formattedAddress;

  PropertyLocation({this.placeId, this.formattedAddress});

  factory PropertyLocation.fromJson(Map<String, dynamic>? j) =>
      PropertyLocation(
        placeId: j?['place_id']?.toString(),
        formattedAddress: j?['formatted_address']?.toString(),
      );
}

/// ✅ Author الموديل بتاع
class PropertyAuthor {
  final String id;
  final String? name;
  final String? email;
  final List<String> role;
  final String? companyName;
  final String? companyLogo;
  final String? companyDescription;
  final String? phoneNumber;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  PropertyAuthor({
    required this.id,
    this.name,
    this.email,
    this.role = const [],
    this.companyName,
    this.companyLogo,
    this.companyDescription,
    this.phoneNumber,
    this.createdAt,
    this.updatedAt,
  });

  factory PropertyAuthor.fromJson(Map<String, dynamic> j) => PropertyAuthor(
    id: j['_id']?.toString() ?? '',
    name: j['name']?.toString(),
    email: j['email']?.toString(),
    role: (j['role'] as List<dynamic>? ?? []).map((e) => e.toString()).toList(),
    companyName: j['companyName']?.toString(),
    companyLogo: j['companyLogo']?.toString(),
    companyDescription: j['companyDescription']?.toString(),
    phoneNumber: j['phoneNumber']?.toString(),
    createdAt:
        j['createdAt'] != null
            ? DateTime.tryParse(j['createdAt'].toString())
            : null,
    updatedAt:
        j['updatedAt'] != null
            ? DateTime.tryParse(j['updatedAt'].toString())
            : null,
  );
}

class PropertyModel {
  final String id;
  final String title;
  final String? description;
  final num? price;
  final PropertyImage? coverImage;
  final List<PropertyImage> images;
  final int? bedrooms;
  final int? bathrooms;
  final int? squareMeter;
  final String? status;
  final String? type;
  final bool? featured;
  final PropertyLocation location;

  /// ✅ جديد: قائمة الـ amenities
  final List<String> amenities;

  /// ✅ جديد: مؤلف/مالك الإعلان
  final PropertyAuthor? author;

  PropertyModel({
    required this.id,
    required this.title,
    this.description,
    this.price,
    this.coverImage,
    required this.images,
    this.bedrooms,
    this.bathrooms,
    this.squareMeter,
    this.status,
    this.type,
    this.featured,
    required this.location,
    this.amenities = const [],
    this.author,
  });

  factory PropertyModel.fromJson(Map<String, dynamic> j) => PropertyModel(
    id: j['_id']?.toString() ?? '',
    title: j['title']?.toString() ?? '',
    description: j['description']?.toString(),
    price: j['price'],
    coverImage:
        j['coverImage'] != null
            ? PropertyImage.fromJson(j['coverImage'] as Map<String, dynamic>)
            : null,
    images:
        (j['images'] as List<dynamic>? ?? [])
            .map((e) => PropertyImage.fromJson(e as Map<String, dynamic>))
            .toList(),
    bedrooms:
        j['bedrooms'] is int ? j['bedrooms'] : (j['bedrooms'] as num?)?.toInt(),
    bathrooms:
        j['bathrooms'] is int
            ? j['bathrooms']
            : (j['bathrooms'] as num?)?.toInt(),
    squareMeter:
        j['squareMeter'] is int
            ? j['squareMeter']
            : (j['squareMeter'] as num?)?.toInt(),
    status: j['status']?.toString(),
    type: j['type']?.toString(),
    featured: j['featured'] as bool?,
    location: PropertyLocation.fromJson(j['location'] as Map<String, dynamic>?),
    amenities:
        (j['amenities'] as List<dynamic>? ?? [])
            .map((e) => e.toString())
            .toList(),
    author:
        j['author'] != null
            ? PropertyAuthor.fromJson(j['author'] as Map<String, dynamic>)
            : null,
  );
}

class PaginatedProperties {
  final List<PropertyModel> items;
  final int count;
  final int totalPages;
  final int currentPage;

  PaginatedProperties({
    required this.items,
    required this.count,
    required this.totalPages,
    required this.currentPage,
  });

  factory PaginatedProperties.fromJson(Map<String, dynamic> j) =>
      PaginatedProperties(
        items:
            (j['items'] as List<dynamic>? ?? [])
                .map((e) => PropertyModel.fromJson(e as Map<String, dynamic>))
                .toList(),
        count: (j['count'] as num?)?.toInt() ?? 0,
        totalPages: (j['totalPages'] as num?)?.toInt() ?? 0,
        currentPage: (j['currentPage'] as num?)?.toInt() ?? 1,
      );

  static PaginatedProperties empty() => PaginatedProperties(
    items: const [],
    count: 0,
    totalPages: 0,
    currentPage: 1,
  );
}
