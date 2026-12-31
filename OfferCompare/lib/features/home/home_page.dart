import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';

/// The starter home screen, restyled to showcase the premium navy & white theme.
///
/// The counter is kept intentionally: it stands in for "offers added to the
/// comparison" and is exercised by the widget test.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _offersAdded = 0;

  void _addOffer() => setState(() => _offersAdded++);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                gradient: AppColors.navyGradient,
                borderRadius: BorderRadius.circular(11),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: AppColors.navy800.withValues(alpha: 0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.compare_arrows_rounded,
                color: AppColors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 11),
            const Text('OfferCompare'),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 112),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const _HeroCard(),
            const SizedBox(height: 18),
            _CounterCard(count: _offersAdded),
            const SizedBox(height: 18),
            const _FeatureStrip(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addOffer,
        tooltip: 'Add offer',
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}

/// Navy gradient hero banner with the value proposition.
class _HeroCard extends StatelessWidget {
  const _HeroCard();

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.navyGradient,
        borderRadius: BorderRadius.circular(26),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppColors.navy900.withValues(alpha: 0.28),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(100),
              border: Border.all(
                color: AppColors.white.withValues(alpha: 0.18),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Icon(
                  Icons.auto_awesome_rounded,
                  size: 14,
                  color: AppColors.white,
                ),
                const SizedBox(width: 7),
                Flexible(
                  child: Text(
                    'SMART OFFER COMPARISON',
                    style: text.labelSmall?.copyWith(
                      color: AppColors.white.withValues(alpha: 0.85),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Compare offers.\nChoose with confidence.',
            style: text.headlineMedium?.copyWith(
              color: AppColors.white,
              fontSize: 25,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Track prices and benefits side by side with clarity built for '
            'smarter decisions.',
            style: text.bodyMedium?.copyWith(
              color: AppColors.white.withValues(alpha: 0.72),
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }
}

/// White elevated card showing how many offers are in the comparison.
class _CounterCard extends StatelessWidget {
  const _CounterCard({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.line),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppColors.navy900.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: <Widget>[
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: AppColors.navy50,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.navy100),
            ),
            child: const Icon(
              Icons.local_offer_rounded,
              color: AppColors.navy800,
              size: 27,
            ),
          ),
          const SizedBox(height: 16),
          Text('OFFERS IN COMPARISON', style: text.labelSmall),
          const SizedBox(height: 6),
          Text(
            '$count',
            style: text.displayLarge?.copyWith(
              fontSize: 58,
              color: AppColors.navy900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            count == 0
                ? 'Tap the + button to add your first offer'
                : 'Tap + to add another offer',
            style: text.bodySmall,
          ),
        ],
      ),
    );
  }
}

/// A compact three-item trust/feature strip.
class _FeatureStrip extends StatelessWidget {
  const _FeatureStrip();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: _FeatureTile(
            icon: Icons.verified_rounded,
            title: 'Verified',
            subtitle: 'Trusted offers',
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _FeatureTile(
            icon: Icons.price_check_rounded,
            title: 'Best value',
            subtitle: 'Auto-ranked',
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _FeatureTile(
            icon: Icons.notifications_active_rounded,
            title: 'Alerts',
            subtitle: 'Price drops',
          ),
        ),
      ],
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        children: <Widget>[
          Icon(icon, color: AppColors.navy700, size: 22),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: text.titleSmall,
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: text.bodySmall?.copyWith(fontSize: 11),
          ),
        ],
      ),
    );
  }
}
