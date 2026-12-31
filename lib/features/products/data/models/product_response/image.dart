class Image {
  final int? id;
  final String? src;
  final String? thumbnail;
  final String? srcset;
  final String? sizes;
  final String? thumbnailSrcset;
  final String? thumbnailSizes;
  final String? name;
  final String? alt;

  const Image({
    this.id,
    this.src,
    this.thumbnail,
    this.srcset,
    this.sizes,
    this.thumbnailSrcset,
    this.thumbnailSizes,
    this.name,
    this.alt,
  });

  factory Image.fromJson(Map<String, dynamic> json) => Image(
    id: json['id'] as int?,
    src: json['src'] as String?,
    thumbnail: json['thumbnail'] as String?,
    srcset: json['srcset'] as String?,
    sizes: json['sizes'] as String?,
    thumbnailSrcset: json['thumbnail_srcset'] as String?,
    thumbnailSizes: json['thumbnail_sizes'] as String?,
    name: json['name'] as String?,
    alt: json['alt'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'src': src,
    'thumbnail': thumbnail,
    'srcset': srcset,
    'sizes': sizes,
    'thumbnail_srcset': thumbnailSrcset,
    'thumbnail_sizes': thumbnailSizes,
    'name': name,
    'alt': alt,
  };
}
