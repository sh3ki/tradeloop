import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../widgets/app_logo.dart';
import 'listing_detail_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final me = MockData.selfUser;
    final myListings = MockData.myListings;
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 210,
          pinned: true,
          actions: [IconButton(icon: const Icon(Icons.settings_outlined, color: Colors.white), onPressed: () {})],
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: BoxDecoration(gradient: AppTheme.heroGradient),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const SizedBox(height: 48),
                Container(
                  width: 76, height: 76,
                  decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: AppTheme.cardShadow),
                  child: Center(child: Text(me.avatar, style: const TextStyle(fontSize: 40))),
                ),
                const SizedBox(height: 8),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text(me.name, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                  if (me.verified) ...[const SizedBox(width: 6), const Icon(Icons.verified, color: Color(0xFF6EE7B7), size: 18)],
                ]),
                Text('${me.rating} ⭐  ·  ${me.reviews} reviews', style: const TextStyle(color: Colors.white70, fontSize: 13)),
              ]),
            ),
          ),
          title: const AppLogo(size: 18, light: true),
        ),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            _StatsRow(listings: myListings.length, reviews: me.reviews, rating: me.rating),
            const SizedBox(height: 20),
            const Align(alignment: Alignment.centerLeft, child: Text('My Listings', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700))),
            const SizedBox(height: 12),
            ...myListings.map((l) => GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ListingDetailScreen(listing: l))),
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: AppTheme.softShadow),
                child: Row(children: [
                  Container(
                    width: 76, height: 76,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [AppTheme.primary.withOpacity(0.1), AppTheme.secondary.withOpacity(0.1)]),
                      borderRadius: const BorderRadius.horizontal(left: Radius.circular(14)),
                    ),
                    child: Center(child: Text(l.emoji, style: const TextStyle(fontSize: 36))),
                  ),
                  Expanded(child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(l.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 2),
                      Text('\$${l.price.toStringAsFixed(0)}', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w800, fontSize: 15)),
                      const SizedBox(height: 2),
                      Text('${l.views} views · ${l.watchlistCount} watching', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                    ]),
                  )),
                ]),
              ),
            )),
            const SizedBox(height: 16),
            const Align(alignment: Alignment.centerLeft, child: Text('Account', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700))),
            const SizedBox(height: 12),
            _MenuItem(Icons.add_box_outlined, 'Create Listing', AppTheme.secondary),
            _MenuItem(Icons.history, 'Purchase History', AppTheme.primary),
            _MenuItem(Icons.star_outline, 'Reviews & Ratings', AppTheme.primary),
            _MenuItem(Icons.lock_outline, 'Privacy & Security', AppTheme.primary),
            _MenuItem(Icons.logout, 'Log Out', Colors.red.shade600),
            const SizedBox(height: 80),
          ]),
        )),
      ]),
    );
  }
}

class _StatsRow extends StatelessWidget {
  final int listings, reviews;
  final double rating;
  const _StatsRow({required this.listings, required this.reviews, required this.rating});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
    child: Row(children: [
      _Stat('$listings', 'Listings'),
      Container(width: 1, height: 36, color: Colors.grey.shade200),
      _Stat('$reviews', 'Reviews'),
      Container(width: 1, height: 36, color: Colors.grey.shade200),
      _Stat(rating.toStringAsFixed(1), 'Rating'),
    ]),
  );
}

class _Stat extends StatelessWidget {
  final String value, label;
  const _Stat(this.value, this.label);

  @override
  Widget build(BuildContext context) => Expanded(child: Column(children: [
    Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.primary)),
    Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
  ]));
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _MenuItem(this.icon, this.label, this.color);

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: AppTheme.softShadow),
    child: ListTile(leading: Icon(icon, color: color), title: Text(label, style: TextStyle(fontWeight: FontWeight.w500, color: label == 'Log Out' ? Colors.red.shade600 : Colors.black87)), trailing: Icon(Icons.chevron_right, color: Colors.grey.shade400)),
  );
}
