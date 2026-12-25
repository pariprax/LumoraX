import 'package:material_ui/material_ui.dart';

/// Shared colors for the dark "Control Center" look from the reference design.
///
/// `AppColors._()` is a private constructor, so nobody can create an
/// `AppColors` object. The class only works as a named box for its constants.
class AppColors {
  AppColors._();

  /// Window background behind the cards. (#10161E)
  static const Color window = Color.fromRGBO(16, 22, 30, 1);

  /// A display card's surface. (#1B2430)
  static const Color card = Color.fromRGBO(27, 36, 48, 1);

  /// Thin white outline around cards, 8% opacity.
  static const Color cardBorder = Color.fromRGBO(255, 255, 255, 0.08);

  static const Color textPrimary = Color.fromRGBO(242, 244, 247, 1); // #F2F4F7
  static const Color textMuted = Color.fromRGBO(154, 165, 177, 1); // #9AA5B1

  /// Slider unfilled track. (#3C434F)
  static const Color track = Color.fromRGBO(60, 67, 79, 1);

  /// Slider filled portion and thumb. (#F0F1F3)
  static const Color fill = Color.fromRGBO(240, 241, 243, 1);
}
