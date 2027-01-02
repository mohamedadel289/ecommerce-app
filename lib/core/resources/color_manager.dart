import 'package:material_ui/material_ui.dart';

class ColorManager {
  static bool isDark = false;

  static const Color primary = Color(0xFF1B4332);
  static const Color primaryDark = Color(0xFF0D2818);
  static const Color darkPrimary = Color(0xFF143527);
  static const Color lightPrimary = Color(0xCC2D6A4F);
  static const Color offWhite = Color(0xFFFAF9F6);
  static const Color darkBackground = Color(0xFF0F1713);

  // أبيض صريح في الدارك مود، وأخضر زمردي فخم في الفاتح
  static Color get brandAccent =>
      isDark ? const Color(0xFFFFFFFF) : const Color(0xFF1B4332);

  static Color get scaffoldBg =>
      isDark ? const Color(0xFF0F1713) : const Color(0xFFFAF9F6);
  static Color get cardBg =>
      isDark ? const Color(0xFF18241E) : const Color(0xFFFFFFFF);
  static Color get containerGray =>
      isDark ? const Color(0xFF1E2D25) : const Color(0xFFF1F3F0);
  static Color get softBorder =>
      isDark ? const Color(0xFF2B3F35) : const Color(0xFFE2E6E1);

  static Color get appBarTitle =>
      isDark ? const Color(0xFFFFFFFF) : const Color(0xFF161A17);
  static Color get text =>
      isDark ? const Color(0xFFFFFFFF) : const Color(0xFF161A17);
  static Color get darkBlue =>
      isDark ? const Color(0xFFFFFFFF) : const Color(0xFF161A17);

  static const Color discountBadge = Color(0xFFC84B31);
  static const Color darkGrey = Color(0xFF4A524C);
  static const Color grey = Color(0xFF8A948D);
  static const Color lightGrey = Color(0xFFB3BBB5);
  static const Color grey1 = Color(0xFF636D66);
  static const Color grey2 = Color(0xFF88928B);

  static const Color starRate = Color(0xFFE5A93C);
  static const Color yellow = Color(0xFFE5A93C);
  static const Color goldAccent = Color(0xFFD4AF37);

  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color transparent = Colors.transparent;
  static const Color error = Color(0xFFD93848);
}
