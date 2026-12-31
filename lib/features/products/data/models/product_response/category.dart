class Category {
  final int? id;
  final String? name;
  final String? slug;
  final String? link;

  const Category({this.id, this.name, this.slug, this.link});

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'] as int?,
    name: json['name'] as String?,
    slug: json['slug'] as String?,
    link: json['link'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'slug': slug,
    'link': link,
  };
}
