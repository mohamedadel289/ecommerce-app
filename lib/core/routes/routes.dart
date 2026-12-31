import 'package:ecommerce/core/di/service_locator.dart';
import 'package:ecommerce/features/auth/data/data_sources/local/auth_local_data_source.dart';

class Routes {
  static const String splash = '/splash';
  static const String register = '/register';
  static const String login = '/login';
  static const String home = '/home';
  static const String cart = '/cart';
  static const String products = '/products';
  static const String productDetails = '/product-details';
  static const String wishlist = '/wishlist';

  static Future<String> getInitialRoute() async {
    try {
      final token = await serviceLocator<AuthLocalDataSource>().getToken();
      return token.isNotEmpty ? home : login;
    } catch (_) {
      return login;
    }
  }
}
