import 'package:ecommerce/core/constants/constants.dart';
import 'package:ecommerce/core/di/service_locator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Routes {
  static const String register = '/register';
  static const String login = '/login';
  static const String home = '/home';
  static const String cart = '/cart';
  static const String products = '/products';
  static const String productDetails = '/product-details';
  static const String wishlist = '/wishlist';

  static String get initialRoute {
    final token = serviceLocator<SharedPreferences>().getString(
      CacheKeys.token,
    );
    return (token != null && token.isNotEmpty) ? home : login;
  }
}
