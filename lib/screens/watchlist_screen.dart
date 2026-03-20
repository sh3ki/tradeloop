import 'package:flutter/material.dart';
import '../models/trade_model.dart';
import '../theme/app_theme.dart';
import '../data/trade_data.dart';
import '../widgets/listing_card.dart';
import '../widgets/app_logo.dart';
import 'listing_detail_screen.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  late List<Listing> _watchlist;

  @override
  void initState() {
    super.initState();
    // Simulate some watched items
    _watchlist = TradeData.listings.where((l) => l.isFeatured).toList();
    for (final l in _watchlist) {
      l.isWatching = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  const AppLogo(size: 34, showText: false),
                  const SizedBox(width: 10),
                  const Text('Watchlist',
                      style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 24,
                          fontWeight: FontWeight.w700)),
                  const Spacer(),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                        color: AppTheme.secondary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8)),
                    child: Text('${_watchlist.length} items',
                        style: const TextStyle(
                            color: AppTheme.secondary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text('Items you\'re watching',
                  style:
                      TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
            ),
            const SizedBox(height: 16),
            // Notification banner
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                    color: AppTheme.accent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12)),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                          color: AppTheme.accent.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8)),
                      child: const Icon(Icons.notifications_active_rounded,
                          color: AppTheme.accent, size: 16),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Price alerts active',
                              style: TextStyle(
                                  color: AppTheme.textPrimary,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600)),
                          Text('You\'ll be notified of price drops',
                              style: TextStyle(
                                  color: AppTheme.textSecondary, fontSize: 11)),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded,
                        color: AppTheme.textSecondary, size: 20),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // List
            Expanded(
              child: _watchlist.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.bookmark_border_rounded,
                              color: AppTheme.textSecondary.withOpacity(0.3),
                              size: 48),
                          const SizedBox(height: 12),
                          const Text('No items yet',
                              style: TextStyle(
                                  color: AppTheme.textSecondary, fontSize: 14)),
                          const SizedBox(height: 4),
                          const Text('Tap the bookmark icon to save items',
                              style: TextStyle(
                                  color: AppTheme.textSecondary, fontSize: 12)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: _watchlist.length,
                      itemBuilder: (ctx, i) => Dismissible(
                        key: ValueKey(_watchlist[i].id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                              color: AppTheme.danger.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(16)),
                          child: const Icon(Icons.delete_rounded,
                              color: AppTheme.danger),
                        ),
                        onDismissed: (_) =>
                            setState(() => _watchlist.removeAt(i)),
                        child: ListingCard(
                          listing: _watchlist[i],
                          onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => ListingDetailScreen(
                                      listing: _watchlist[i]))),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
