import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../models/trade_model.dart';
import '../theme/app_theme.dart';
import '../data/trade_data.dart';
import '../widgets/listing_card.dart';
import '../widgets/app_logo.dart';
import 'listing_detail_screen.dart';

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key});

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  ListingCategory? _selectedCategory;
  String _searchQuery = '';
  final _searchCtrl = TextEditingController();

  List<Listing> get _filtered {
    var list = TradeData.listings;
    if (_selectedCategory != null)
      list = list.where((l) => l.category == _selectedCategory).toList();
    if (_searchQuery.isNotEmpty)
      list = list
          .where(
              (l) => l.title.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    return list;
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            AppLogo(size: 34, showText: false),
                            SizedBox(width: 10),
                            Text('Marketplace',
                                style: TextStyle(
                                    color: AppTheme.textPrimary,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700)),
                          ],
                        ),
                        SizedBox(height: 2),
                        Text('Find great deals nearby',
                            style: TextStyle(
                                color: AppTheme.textSecondary, fontSize: 13)),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                        color: AppTheme.cardBg,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: AppTheme.cardShadow),
                    child: IconButton(
                      icon: const Icon(Icons.tune_rounded,
                          color: AppTheme.primary, size: 20),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Search
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                decoration: BoxDecoration(
                    color: AppTheme.cardBg,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: AppTheme.cardShadow),
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: (v) => setState(() => _searchQuery = v),
                  decoration: InputDecoration(
                    hintText: 'Search listings...',
                    hintStyle: TextStyle(
                        color: AppTheme.textSecondary.withOpacity(0.5),
                        fontSize: 14),
                    prefixIcon: Icon(Icons.search_rounded,
                        color: AppTheme.textSecondary.withOpacity(0.5)),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close_rounded, size: 18),
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _searchQuery = '');
                            })
                        : null,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Category chips
            SizedBox(
              height: 38,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _buildChip(null, 'All'),
                  ...ListingCategory.values.map((c) => _buildChip(c, c.label)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Results count
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Text('${filtered.length} listings',
                      style: const TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 12,
                          fontWeight: FontWeight.w500)),
                  const Spacer(),
                  Text('Sort: Newest',
                      style: TextStyle(
                          color: AppTheme.secondary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Listings
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Icon(Icons.search_off_rounded,
                          color: AppTheme.textSecondary.withOpacity(0.3),
                          size: 48),
                      const SizedBox(height: 12),
                      const Text('No listings found',
                          style: TextStyle(
                              color: AppTheme.textSecondary, fontSize: 14)),
                    ]))
                  : AnimationLimiter(
                      child: ListView.builder(
                        padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                        itemCount: filtered.length,
                        itemBuilder: (ctx, i) =>
                            AnimationConfiguration.staggeredList(
                          position: i,
                          duration: const Duration(milliseconds: 400),
                          child: SlideAnimation(
                            verticalOffset: 40,
                            child: FadeInAnimation(
                              child: ListingCard(
                                listing: filtered[i],
                                onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) => ListingDetailScreen(
                                            listing: filtered[i]))),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(ListingCategory? cat, String label) {
    final selected = _selectedCategory == cat;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () => setState(() => _selectedCategory = cat),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? AppTheme.secondary : AppTheme.cardBg,
            borderRadius: BorderRadius.circular(10),
            boxShadow: selected ? null : AppTheme.cardShadow,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (cat != null) ...[
                Icon(cat.icon,
                    size: 14,
                    color: selected ? Colors.white : AppTheme.textSecondary),
                const SizedBox(width: 5),
              ],
              Text(label,
                  style: TextStyle(
                      color: selected ? Colors.white : AppTheme.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}
