import 'package:material_ui/material_ui.dart';

// Colors from the mockup (docs/mockup/index.html :root).
class AppColors {
  static const Color primary = Color(0xFF7B5CFA);
  static const Color primary2 = Color(0xFF6E4FF6);
  static const Color primaryLight = Color(0xFFF3EEFF);
  static const Color primaryLight2 = Color(0xFFE9E1FF);
  static const Color primaryText = Color(0xFF5B3FD6);

  static const Color background = Color(0xFFF6F1FF);
  static const Color card = Color(0xFFFFFFFF);
  static const Color line = Color(0xFFEEE8FA);
  static const Color field = Color(0xFFE4DEF2);
  static const Color outline = Color(0xFFCFC3FA);

  static const Color text = Color(0xFF1F1B2E);
  static const Color text2 = Color(0xFF6E6A80);
  static const Color text3 = Color(0xFF9C98AE);

  static const Color green = Color(0xFF3DB874);
  static const Color greenLight = Color(0xFFE6F7EE);
  static const Color blue = Color(0xFF4F8EF7);
  static const Color blueLight = Color(0xFFE8F0FF);
  static const Color orange = Color(0xFFFF8A3D);
  static const Color orangeLight = Color(0xFFFFF0E4);
  static const Color pink = Color(0xFFFF5C8A);
  static const Color pinkLight = Color(0xFFFFE8EF);
  static const Color red = Color(0xFFF04A4A);
  static const Color redLight = Color(0xFFFFE7E7);
  static const Color yellow = Color(0xFFFFB547);
  static const Color dark = Color(0xFF2A2540);

  // Light tint behind each category card (TINT in the mockup).
  static const Color tintSubscription = Color(0xFFF1ECFF);
  static const Color tintFood = Color(0xFFE7F8EE);
  static const Color tintWarranty = Color(0xFFE8F0FF);
  static const Color tintCosmetic = Color(0xFFFFEFE6);
  static const Color tintAi = Color(0xFFFFF1E0);
  static const Color tintStreaming = Color(0xFFE6F7EE);
  static const Color tintPink = Color(0xFFFFEAF1);

  static const LinearGradient pageGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFF6F1FF), Color(0xFFFBF9FF), Color(0xFFFFFFFF)],
    stops: [0.0, 0.45, 1.0],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF8E6FFF), Color(0xFF6A4BF2)],
  );

  static const LinearGradient buttonGradient = LinearGradient(
    colors: [Color(0xFF8B6DFF), Color(0xFF6E4FF6)],
  );

  static const LinearGradient imageGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFF1EBFF), Color(0xFFE2D8FF)],
  );
}
