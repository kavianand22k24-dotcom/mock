import 'package:material_ui/material_ui.dart';

/// Brand palette for OfferCompare — deep, premium navy paired with crisp white.
abstract final class AppColors {
  AppColors._();

  // ── Navy scale ──────────────────────────────────────────────────────────
  static const Color navy950 = Color(0xFF050E24);
  static const Color navy900 = Color(0xFF081A3A);
  static const Color navy800 = Color(0xFF0D2654); // Primary brand navy
  static const Color navy700 = Color(0xFF14356F);
  static const Color navy600 = Color(0xFF1E4A94);
  static const Color navy500 = Color(0xFF2E63C4);
  static const Color navy300 = Color(0xFF8AA6D6);
  static const Color navy200 = Color(0xFFB9C9E6);
  static const Color navy100 = Color(0xFFDCE6F5);
  static const Color navy50 = Color(0xFFF1F5FC);

  // ── Neutrals ────────────────────────────────────────────────────────────
  static const Color white = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF0C1730); // Primary text
  static const Color textSecondary = Color(0xFF4E5D7C);
  static const Color textTertiary = Color(0xFF8492AD);
  static const Color line = Color(0xFFE3E9F4); // Hairline borders

  // ── Semantic (kept muted to stay on-brand) ─────────────────────────────
  static const Color success = Color(0xFF1F9D6B);
  static const Color danger = Color(0xFFD64550);

  // ── Gradients ───────────────────────────────────────────────────────────
  static const LinearGradient navyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[navy900, navy700, navy600],
    stops: <double>[0.0, 0.55, 1.0],
  );
}
