import 'package:ecommerce/features/products/data/models/product_response/add_to_cart.dart';
import 'package:ecommerce/features/products/data/models/product_response/brand.dart';
import 'package:ecommerce/features/products/data/models/product_response/category.dart';
import 'package:ecommerce/features/products/data/models/product_response/dimensions.dart';
import 'package:ecommerce/features/products/data/models/product_response/extensions.dart';
import 'package:ecommerce/features/products/data/models/product_response/image.dart';
import 'package:ecommerce/features/products/data/models/product_response/links.dart';
import 'package:ecommerce/features/products/data/models/product_response/prices.dart';
import 'package:ecommerce/features/products/data/models/product_response/stock_availability.dart';
import 'package:ecommerce/features/products/data/models/product_response/tag.dart';

class ProductResponse {
  final int? id;
  final String? name;
  final String? slug;
  final int? parent;
  final String? type;
  final String? variation;
  final String? permalink;
  final String? sku;
  final String? globalUniqueId;
  final String? shortDescription;
  final String? description;
  final bool? onSale;
  final Prices? prices;
  final String? priceHtml;
  final String? averageRating;
  final int? reviewCount;
  final List<Image>? images;
  final List<Category>? categories;
  final List<Tag>? tags;
  final List<Brand>? brands;
  final List<dynamic>? attributes;
  final List<dynamic>? variations;
  final List<dynamic>? groupedProducts;
  final bool? hasOptions;
  final bool? isPurchasable;
  final bool? isInStock;
  final bool? isOnBackorder;
  final dynamic lowStockRemaining;
  final StockAvailability? stockAvailability;
  final bool? soldIndividually;
  final String? weight;
  final Dimensions? dimensions;
  final String? formattedWeight;
  final String? formattedDimensions;
  final AddToCart? addToCart;
  final bool? isPasswordProtected;
  final Extensions? extensions;
  final Links? links;

  const ProductResponse({
    this.id,
    this.name,
    this.slug,
    this.parent,
    this.type,
    this.variation,
    this.permalink,
    this.sku,
    this.globalUniqueId,
    this.shortDescription,
    this.description,
    this.onSale,
    this.prices,
    this.priceHtml,
    this.averageRating,
    this.reviewCount,
    this.images,
    this.categories,
    this.tags,
    this.brands,
    this.attributes,
    this.variations,
    this.groupedProducts,
    this.hasOptions,
    this.isPurchasable,
    this.isInStock,
    this.isOnBackorder,
    this.lowStockRemaining,
    this.stockAvailability,
    this.soldIndividually,
    this.weight,
    this.dimensions,
    this.formattedWeight,
    this.formattedDimensions,
    this.addToCart,
    this.isPasswordProtected,
    this.extensions,
    this.links,
  });

  factory ProductResponse.fromJson(Map<String, dynamic> json) {
    return ProductResponse(
      id: json['id'] as int?,
      name: json['name'] as String?,
      slug: json['slug'] as String?,
      parent: json['parent'] as int?,
      type: json['type'] as String?,
      variation: json['variation'] as String?,
      permalink: json['permalink'] as String?,
      sku: json['sku'] as String?,
      globalUniqueId: json['global_unique_id'] as String?,
      shortDescription: json['short_description'] as String?,
      description: json['description'] as String?,
      onSale: json['on_sale'] as bool?,
      prices: json['prices'] == null
          ? null
          : Prices.fromJson(json['prices'] as Map<String, dynamic>),
      priceHtml: json['price_html'] as String?,
      averageRating: json['average_rating'] as String?,
      reviewCount: json['review_count'] as int?,
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => Image.fromJson(e as Map<String, dynamic>))
          .toList(),
      categories: (json['categories'] as List<dynamic>?)
          ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList(),
      tags: (json['tags'] as List<dynamic>?)
          ?.map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      brands: (json['brands'] as List<dynamic>?)
          ?.map((e) => Brand.fromJson(e as Map<String, dynamic>))
          .toList(),
      attributes: json['attributes'] as List<dynamic>?,
      variations: json['variations'] as List<dynamic>?,
      groupedProducts: json['grouped_products'] as List<dynamic>?,
      hasOptions: json['has_options'] as bool?,
      isPurchasable: json['is_purchasable'] as bool?,
      isInStock: json['is_in_stock'] as bool?,
      isOnBackorder: json['is_on_backorder'] as bool?,
      lowStockRemaining: json['low_stock_remaining'] as dynamic,
      stockAvailability: json['stock_availability'] == null
          ? null
          : StockAvailability.fromJson(
              json['stock_availability'] as Map<String, dynamic>,
            ),
      soldIndividually: json['sold_individually'] as bool?,
      weight: json['weight'] as String?,
      dimensions: json['dimensions'] == null
          ? null
          : Dimensions.fromJson(json['dimensions'] as Map<String, dynamic>),
      formattedWeight: json['formatted_weight'] as String?,
      formattedDimensions: json['formatted_dimensions'] as String?,
      addToCart: json['add_to_cart'] == null
          ? null
          : AddToCart.fromJson(json['add_to_cart'] as Map<String, dynamic>),
      isPasswordProtected: json['is_password_protected'] as bool?,
      extensions: json['extensions'] is Map<String, dynamic>
          ? Extensions.fromJson(json['extensions'] as Map<String, dynamic>)
          : null,
      links: json['_links'] == null
          ? null
          : Links.fromJson(json['_links'] as Map<String, dynamic>),
    );
  }
}
