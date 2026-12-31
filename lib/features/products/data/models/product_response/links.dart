import 'package:ecommerce/features/products/data/models/product_response/collection.dart';
import 'package:ecommerce/features/products/data/models/product_response/related.dart';
import 'package:ecommerce/features/products/data/models/product_response/self.dart';

class Links {
  final List<Self>? self;
  final List<Collection>? collection;
  final List<Related>? related;

  const Links({this.self, this.collection, this.related});

  factory Links.fromJson(Map<String, dynamic> json) => Links(
    self: (json['self'] as List<dynamic>?)
        ?.map((e) => Self.fromJson(e as Map<String, dynamic>))
        .toList(),
    collection: (json['collection'] as List<dynamic>?)
        ?.map((e) => Collection.fromJson(e as Map<String, dynamic>))
        .toList(),
    related: (json['related'] as List<dynamic>?)
        ?.map((e) => Related.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'self': self?.map((e) => e.toJson()).toList(),
    'collection': collection?.map((e) => e.toJson()).toList(),
    'related': related?.map((e) => e.toJson()).toList(),
  };
}
