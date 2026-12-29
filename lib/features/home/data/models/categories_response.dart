class CategoriesResponse {
  final int id;
  final String name;
  final String slug;
  final String description;
  final int parent;
  final int count;
  final String? image;
  final int reviewCount;
  final String permalink;

  const CategoriesResponse({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.parent,
    required this.count,
    required this.image,
    required this.reviewCount,
    required this.permalink,
  });

  factory CategoriesResponse.fromJson(Map<String, dynamic> json) {
    return CategoriesResponse(
      id: json['id'] as int,
      name: json['name'] as String,
      slug: json['slug'] as String,
      description: json['description'] as String,
      parent: json['parent'] as int,
      count: json['count'] as int,
      image: (json['image'] as Map<String, dynamic>?)?['src'] as String?,
      reviewCount: json['review_count'] as int,
      permalink: json['permalink'] as String,
    );
  }
}
