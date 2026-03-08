import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../widgets/app_logo.dart';
import 'listing_detail_screen.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = MockData.watchlist;
    return Scaffold(
      appBar: AppBar(
        title: const AppLogo(size: 20, light: true),
        flexibleSpace: Container(decoration: BoxDecoration(gradient: AppTheme.heroGradient)),
        actions: [IconButton(icon: const Icon(Icons.notifications_outlined, color: Colors.white), onPressed: () {})],
      ),
      body: items.isEmpty
          ? const Center(child: Text('No items in watchlist'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              itemBuilder: (_, i) {
                final l = items[i];
                return GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ListingDetailScreen(listing: l))),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
                    child: Row(children: [
                      Container(
                        width: 90, height: 90,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [AppTheme.primary.withOpacity(0.1), AppTheme.secondary.withOpacity(0.1)]),
                          borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                        ),
                        child: Center(child: Text(l.emoji, style: const TextStyle(fontSize: 36))),
                      ),
                      Expanded(child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(l.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700), maxLines: 2, overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 4),
                          Text('\$${l.price.toStringAsFixed(0)}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.primary)),
                          const SizedBox(height: 4),
                          Row(children: [
                            Text(l.seller.name, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                            const Spacer(),
                            Text(l.postedAt, style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                          ]),
                        ]),
                      )),
                    ]),
                  ),
                );
              },
            ),
    );
  }
}
