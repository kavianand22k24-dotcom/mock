import 'package:material_ui/material_ui.dart';

import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_page.dart';

void main() {
  runApp(const OfferCompareApp());
}

/// OfferCompare — compare offers side by side.
class OfferCompareApp extends StatelessWidget {
  const OfferCompareApp({super.key});

  /// Maximum width of the app column on wide (web/desktop/tablet) screens.
  static const double _maxAppWidth = 560;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OfferCompare',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      // On wide screens the app stays a centered, phone-like column instead of
      // stretching the cards across the whole window.
      home: ColoredBox(
        color: AppColors.navy50,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxAppWidth),
            child: const HomePage(),
          ),
        ),
      ),
    );
  }
}
