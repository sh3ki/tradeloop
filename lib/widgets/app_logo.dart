import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool light;
  const AppLogo({super.key, this.size = 24, this.light = false});

  @override
  Widget build(BuildContext context) {
    final textColor = light ? Colors.white : AppTheme.primary;
    final accentColor = light ? const Color(0xFF6EE7B7) : AppTheme.secondary;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: size * 1.4,
        height: size * 1.4,
        decoration: BoxDecoration(
          gradient: AppTheme.greenGradient,
          borderRadius: BorderRadius.circular(size * 0.3),
        ),
        child: Center(child: Text('🔄', style: TextStyle(fontSize: size * 0.75))),
      ),
      const SizedBox(width: 6),
      RichText(text: TextSpan(children: [
        TextSpan(text: 'Trade', style: TextStyle(fontSize: size, fontWeight: FontWeight.w800, color: textColor)),
        TextSpan(text: 'Loop', style: TextStyle(fontSize: size, fontWeight: FontWeight.w800, color: accentColor)),
      ])),
    ]);
  }
}

class ListingCard extends StatefulWidget {
  final dynamic listing;
  final VoidCallback? onTap;
  const ListingCard({super.key, required this.listing, this.onTap});

  @override
  State<ListingCard> createState() => _ListingCardState();
}

class _ListingCardState extends State<ListingCard> {
  @override
  Widget build(BuildContext context) {
    final l = widget.listing;
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Stack(children: [
            Container(
              height: 130,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [AppTheme.primary.withOpacity(0.1), AppTheme.secondary.withOpacity(0.1)]),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Center(child: Text(l.emoji, style: const TextStyle(fontSize: 56))),
            ),
            if (l.isFeatured) Positioned(top: 8, left: 8, child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(gradient: AppTheme.goldGradient, borderRadius: BorderRadius.circular(8)),
              child: const Text('Featured', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
            )),
            Positioned(top: 8, right: 8, child: GestureDetector(
              onTap: () => setState(() => l.isWatching = !l.isWatching),
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: AppTheme.softShadow),
                child: Icon(l.isWatching ? Icons.bookmark : Icons.bookmark_outline, size: 18, color: l.isWatching ? AppTheme.primary : Colors.grey),
              ),
            )),
          ]),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700), maxLines: 1, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 4),
              Row(children: [
                Text('\$${l.price.toStringAsFixed(0)}', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.primary)),
                if (l.originalPrice != null) ...[
                  const SizedBox(width: 4),
                  Text('\$${l.originalPrice!.toStringAsFixed(0)}', style: const TextStyle(fontSize: 11, decoration: TextDecoration.lineThrough, color: Colors.grey)),
                ],
              ]),
              const SizedBox(height: 4),
              Row(children: [
                Text(l.seller.avatar, style: const TextStyle(fontSize: 12)),
                const SizedBox(width: 4),
                Expanded(child: Text(l.seller.name, style: const TextStyle(fontSize: 11, color: Colors.grey), overflow: TextOverflow.ellipsis)),
                Text(l.postedAt, style: const TextStyle(fontSize: 10, color: Colors.grey)),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }
}
