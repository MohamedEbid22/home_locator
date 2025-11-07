class Article {
  final String id;
  final String title;
  final String description;
  final String titleAr;
  final String descriptionAr;
  final String content;
  final String contentAr;
  final String coverImage;
  final int likes;
  final List<String> tags;

  Article({
    required this.id,
    required this.title,
    required this.description,
    required this.titleAr,
    required this.descriptionAr,
    required this.content,
    required this.contentAr,
    required this.coverImage,
    required this.likes,
    required this.tags,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json["_id"],
      title: json["title"] ?? "",
      description: json["description"] ?? "",
      titleAr: json["titleAr"] ?? "",
      descriptionAr: json["descriptionAr"] ?? "",
      content: json["content"] ?? "",
      contentAr: json["contentAr"] ?? "",
      coverImage: json["coverImage"] ?? "",
      likes: json["likes"] ?? 0,
      tags: List<String>.from(json["tags"] ?? []),
    );
  }

  // ✅ نسخة جديدة بنفس القيم مع إمكانية تعديل بعضها
  Article copyWith({
    String? id,
    String? title,
    String? description,
    String? titleAr,
    String? descriptionAr,
    String? content,
    String? contentAr,
    String? coverImage,
    int? likes,
    List<String>? tags,
  }) {
    return Article(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      titleAr: titleAr ?? this.titleAr,
      descriptionAr: descriptionAr ?? this.descriptionAr,
      content: content ?? this.content,
      contentAr: contentAr ?? this.contentAr,
      coverImage: coverImage ?? this.coverImage,
      likes: likes ?? this.likes,
      tags: tags ?? this.tags,
    );
  }
}
