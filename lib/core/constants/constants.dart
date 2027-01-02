class APIConstants {
  static const String siteURL = 'https://shopora.studio';
  static const String baseURL = '$siteURL/wp-json/';

  // Auth (Simple JWT Login)
  static const String registerEndpoint = 'simple-jwt-login/v1/users';
  static const String loginEndpoint = 'simple-jwt-login/v1/auth';
  static const String validateEndpoint = 'simple-jwt-login/v1/auth/validate';
  static const String deleteEndpoint = 'simple-jwt-login/v1/users';

  // Store (WooCommerce Store API)
  static const String productsEndpoint = 'wc/store/v1/products';
  static const String categoriesEndpoint = 'wc/store/v1/products/categories';
  static const String cartEndpoint = 'wc/store/v1/cart';
  static const String addToCartEndpoint = 'wc/store/v1/cart/add-item';
  static const String updateCartItemEndpoint = 'wc/store/v1/cart/update-item';
  static const String removeCartItemEndpoint = 'wc/store/v1/cart/remove-item';
}

class CacheKeys {
  static const String token = 'token';
  static const String cartToken = 'cart_token';
  static const String isDark = 'is_dark';
}
