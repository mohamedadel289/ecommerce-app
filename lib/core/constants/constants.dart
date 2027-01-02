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
}

class CacheKeys {
  static const String token = 'token';
  static const String isDark = 'is_dark';
}
