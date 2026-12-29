class Category {
  final int id;
  final String name;
  final String? image;
  final int parent;

  const Category({
    required this.id,
    required this.name,
    this.image,
    required this.parent,
  });
}
