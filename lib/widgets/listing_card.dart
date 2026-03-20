import 'package:flutter/material.dart';
import '../models/trade_model.dart';
import '../theme/app_theme.dart';

class ListingCard extends StatelessWidget {
  final Listing listing;
  final VoidCallback? onTap;

  const ListingCard({super.key, required this.listing, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppTheme.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image area
            Container(
              height: 160,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppTheme.primary.withOpacity(0.06),
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.network(
                      listing.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Center(
                        child: Icon(listing.icon,
                            color: AppTheme.primary.withOpacity(0.2), size: 56),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.06),
                            Colors.black.withOpacity(0.2)
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (listing.isFeatured)
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                            color: AppTheme.accent,
                            borderRadius: BorderRadius.circular(6)),
                        child: const Text('Featured',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w700)),
                      ),
                    ),
                  if (listing.discount != null)
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                            color: AppTheme.danger,
                            borderRadius: BorderRadius.circular(6)),
                        child: Text('-${listing.discount!.round()}%',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w700)),
                      ),
                    ),
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                          color: AppTheme.cardBg,
                          shape: BoxShape.circle,
                          boxShadow: AppTheme.cardShadow),
                      child: Icon(
                        listing.isWatching
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        color: listing.isWatching
                            ? AppTheme.secondary
                            : AppTheme.textSecondary,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Details
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                            color: AppTheme.secondary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4)),
                        child: Text(listing.category.label,
                            style: const TextStyle(
                                color: AppTheme.secondary,
                                fontSize: 10,
                                fontWeight: FontWeight.w600)),
                      ),
                      const Spacer(),
                      Icon(Icons.visibility_rounded,
                          color: AppTheme.textSecondary.withOpacity(0.4),
                          size: 13),
                      const SizedBox(width: 3),
                      Text('${listing.views}',
                          style: const TextStyle(
                              color: AppTheme.textSecondary, fontSize: 11)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(listing.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text('\$${listing.price.toStringAsFixed(0)}',
                          style: const TextStyle(
                              color: AppTheme.secondary,
                              fontSize: 16,
                              fontWeight: FontWeight.w700)),
                      if (listing.originalPrice != null) ...[
                        const SizedBox(width: 6),
                        Text('\$${listing.originalPrice!.toStringAsFixed(0)}',
                            style: const TextStyle(
                                color: AppTheme.textSecondary,
                                fontSize: 12,
                                decoration: TextDecoration.lineThrough)),
                      ],
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            color: AppTheme.surface),
                        clipBehavior: Clip.antiAlias,
                        child: Image.network(
                          listing.seller.photoUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Center(
                            child: Text(listing.seller.initials,
                                style: const TextStyle(
                                    color: AppTheme.primary,
                                    fontSize: 8,
                                    fontWeight: FontWeight.w700)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(listing.seller.name,
                          style: const TextStyle(
                              color: AppTheme.textSecondary, fontSize: 11)),
                      if (listing.seller.verified) ...[
                        const SizedBox(width: 3),
                        const Icon(Icons.verified_rounded,
                            color: AppTheme.secondary, size: 13),
                      ],
                      const Spacer(),
                      Text(listing.postedAt,
                          style: const TextStyle(
                              color: AppTheme.textSecondary, fontSize: 10)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
