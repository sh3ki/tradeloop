import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/trade_model.dart';

class ListingDetailScreen extends StatefulWidget {
  final Listing listing;
  const ListingDetailScreen({super.key, required this.listing});

  @override
  State<ListingDetailScreen> createState() => _ListingDetailScreenState();
}

class _ListingDetailScreenState extends State<ListingDetailScreen> {
  late Listing _l;

  @override
  void initState() {
    super.initState();
    _l = widget.listing;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 260,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [AppTheme.primary.withOpacity(0.15), AppTheme.secondary.withOpacity(0.15)]),
              ),
              child: Center(child: Text(_l.emoji, style: const TextStyle(fontSize: 120))),
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(_l.isWatching ? Icons.bookmark : Icons.bookmark_outline, color: Colors.white),
              onPressed: () => setState(() => _l.isWatching = !_l.isWatching),
            ),
            IconButton(icon: const Icon(Icons.share_outlined, color: Colors.white), onPressed: () {}),
          ],
        ),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(_l.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800))),
              if (_l.isFeatured) Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(gradient: AppTheme.goldGradient, borderRadius: BorderRadius.circular(10)),
                child: const Text('Featured', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
              ),
            ]),
            const SizedBox(height: 8),
            Row(children: [
              Text('\$${_l.price.toStringAsFixed(0)}', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppTheme.primary)),
              if (_l.originalPrice != null) ...[
                const SizedBox(width: 10),
                Text('\$${_l.originalPrice!.toStringAsFixed(0)}', style: const TextStyle(fontSize: 16, decoration: TextDecoration.lineThrough, color: Colors.grey)),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(6)),
                  child: Text('${_l.discount!.toStringAsFixed(0)}% off', style: TextStyle(color: Colors.green.shade700, fontWeight: FontWeight.w700, fontSize: 12)),
                ),
              ],
            ]),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: AppTheme.softShadow),
              child: Row(children: [
                Text(_l.seller.avatar, style: const TextStyle(fontSize: 32)),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Text(_l.seller.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                    if (_l.seller.verified) ...[const SizedBox(width: 4), Icon(Icons.verified, color: AppTheme.primary, size: 16)],
                  ]),
                  Text('${_l.seller.rating} ⭐  ·  ${_l.seller.reviews} reviews', style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                ])),
                Icon(Icons.chevron_right, color: Colors.grey.shade400),
              ]),
            ),
            const SizedBox(height: 16),
            Row(children: [
              _StatChip(Icons.remove_red_eye_outlined, '${_l.views} views'),
              const SizedBox(width: 10),
              _StatChip(Icons.bookmark_outline, '${_l.watchlistCount} watching'),
              const SizedBox(width: 10),
              _StatChip(Icons.access_time, _l.postedAt),
            ]),
            const SizedBox(height: 16),
            const Text('Description', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(_l.description, style: TextStyle(fontSize: 14, color: Colors.grey.shade700, height: 1.5)),
            const SizedBox(height: 100),
          ]),
        )),
      ]),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        decoration: BoxDecoration(color: Colors.white, boxShadow: AppTheme.cardShadow),
        child: Row(children: [
          Expanded(child: OutlinedButton.icon(
            icon: const Icon(Icons.chat_bubble_outline),
            label: const Text('Message Seller'),
            onPressed: () {},
            style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), foregroundColor: AppTheme.primary, side: BorderSide(color: AppTheme.primary)),
          )),
          const SizedBox(width: 12),
          Expanded(child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14)),
            child: const Text('Make Offer', style: TextStyle(fontWeight: FontWeight.w700)),
          )),
        ]),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _StatChip(this.icon, this.label);

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), boxShadow: AppTheme.softShadow),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 14, color: Colors.grey.shade600),
      const SizedBox(width: 4),
      Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
    ]),
  );
}
