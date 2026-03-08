import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/trade_model.dart';
import '../widgets/app_logo.dart';
import 'listing_detail_screen.dart';

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key});

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  String _selectedCategory = 'All';
  String _searchQuery = '';

  List<Listing> get _filtered {
    return MockData.listings.where((l) {
      final matchCat = _selectedCategory == 'All' || l.category.label == _selectedCategory;
      final matchSearch = _searchQuery.isEmpty || l.title.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchCat && matchSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          pinned: true,
          expandedHeight: 130,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: BoxDecoration(gradient: AppTheme.heroGradient),
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                Row(children: [
                  const AppLogo(size: 22, light: true),
                  const Spacer(),
                  IconButton(icon: const Icon(Icons.tune, color: Colors.white), onPressed: () {}),
                ]),
                const SizedBox(height: 8),
                TextField(
                  onChanged: (v) => setState(() => _searchQuery = v),
                  decoration: InputDecoration(
                    hintText: 'Search listings...',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    filled: true, fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
              ]),
            ),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(
          height: 52,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            itemCount: MockData.categories.length,
            itemBuilder: (_, i) {
              final cat = MockData.categories[i];
              final active = cat == _selectedCategory;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => setState(() => _selectedCategory = cat),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    decoration: BoxDecoration(
                      color: active ? AppTheme.primary : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: AppTheme.softShadow,
                    ),
                    child: Text(cat, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: active ? Colors.white : Colors.grey.shade700)),
                  ),
                ),
              );
            },
          ),
        )),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (ctx, i) => AnimationConfiguration.staggeredGrid(
                position: i,
                columnCount: 2,
                duration: const Duration(milliseconds: 400),
                child: ScaleAnimation(child: FadeInAnimation(child: ListingCard(
                  listing: _filtered[i],
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ListingDetailScreen(listing: _filtered[i]))),
                ))),
              ),
              childCount: _filtered.length,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.72, crossAxisSpacing: 12, mainAxisSpacing: 12),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 80)),
      ]),
    );
  }
}
