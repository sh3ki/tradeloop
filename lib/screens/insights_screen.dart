import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  static const _cards = [
    (
      title: 'Trending This Week',
      subtitle:
          'Premium gadgets and collector cards are leading demand in Manila.',
      imageUrl:
          'https://images.unsplash.com/photo-1556740738-b6a63e27c4df?auto=format&fit=crop&w=1200&q=80',
    ),
    (
      title: 'Best Time To List',
      subtitle:
          'Evening listings between 7:00 PM and 9:00 PM get higher engagement.',
      imageUrl:
          'https://images.unsplash.com/photo-1460925895917-afdab827c52f?auto=format&fit=crop&w=1200&q=80',
    ),
    (
      title: 'Buyer Behavior',
      subtitle: 'Listings with 3+ photos receive up to 2.2x more inquiries.',
      imageUrl: 'https://loremflickr.com/1200/800/analytics,dashboard',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          children: [
            const Row(
              children: [
                AppLogo(size: 36, showText: false),
                SizedBox(width: 10),
                Text('Insights',
                    style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 24,
                        fontWeight: FontWeight.w700)),
              ],
            ),
            const SizedBox(height: 6),
            const Text('Market pulse for smarter trades',
                style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: const LinearGradient(
                  colors: [Color(0xFF2F3B45), Color(0xFF1E272E)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Weekly Activity',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500)),
                  SizedBox(height: 6),
                  Text('+18.4%',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w800)),
                  SizedBox(height: 2),
                  Text('Compared to last week',
                      style: TextStyle(color: Color(0xFFCFD8E3), fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ..._cards.map(
              (card) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: AppTheme.cardBg,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: AppTheme.cardShadow,
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      card.imageUrl,
                      height: 140,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        height: 140,
                        color: AppTheme.surface,
                        alignment: Alignment.center,
                        child: const Icon(Icons.broken_image_rounded,
                            color: AppTheme.textSecondary),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(card.title,
                              style: const TextStyle(
                                  color: AppTheme.textPrimary,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700)),
                          const SizedBox(height: 4),
                          Text(card.subtitle,
                              style: const TextStyle(
                                  color: AppTheme.textSecondary,
                                  fontSize: 12,
                                  height: 1.5)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
