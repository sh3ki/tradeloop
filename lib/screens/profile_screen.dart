import 'package:flutter/material.dart';
import '../models/trade_model.dart';
import '../theme/app_theme.dart';
import '../data/trade_data.dart';
import '../widgets/app_logo.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = TradeData.currentUser;
    final myListings =
        TradeData.listings.where((l) => l.seller.id == 'u0').take(3).toList();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  AppLogo(size: 34, showText: false),
                  SizedBox(width: 10),
                  Text('Profile',
                      style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 24,
                          fontWeight: FontWeight.w700)),
                ],
              ),
              const SizedBox(height: 20),
              // Avatar + info
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: AppTheme.cardBg,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: AppTheme.cardShadow),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                          color: AppTheme.secondary.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(18)),
                      clipBehavior: Clip.antiAlias,
                      child: Image.network(
                        user.photoUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Center(
                            child: Text(user.initials,
                                style: const TextStyle(
                                    color: AppTheme.secondary,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700))),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(user.name,
                                  style: const TextStyle(
                                      color: AppTheme.textPrimary,
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700)),
                              if (user.verified) ...[
                                const SizedBox(width: 5),
                                const Icon(Icons.verified_rounded,
                                    color: AppTheme.secondary, size: 17),
                              ],
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.star_rounded,
                                  color: AppTheme.accent, size: 15),
                              const SizedBox(width: 3),
                              Text('${user.rating}',
                                  style: const TextStyle(
                                      color: AppTheme.textPrimary,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600)),
                              const SizedBox(width: 6),
                              Text('(${user.reviews} reviews)',
                                  style: const TextStyle(
                                      color: AppTheme.textSecondary,
                                      fontSize: 12)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                          color: AppTheme.surface,
                          borderRadius: BorderRadius.circular(10)),
                      child: const Icon(Icons.edit_rounded,
                          color: AppTheme.primary, size: 18),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Stats row
              Row(
                children: [
                  _statBox('12', 'Listed', Icons.storefront_rounded),
                  const SizedBox(width: 10),
                  _statBox('8', 'Sold', Icons.sell_rounded),
                  const SizedBox(width: 10),
                  _statBox('3', 'Bought', Icons.shopping_bag_rounded),
                ],
              ),
              const SizedBox(height: 24),
              // My listings
              Row(
                children: [
                  const Text('My Listings',
                      style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w700)),
                  const Spacer(),
                  Text('View All',
                      style: TextStyle(
                          color: AppTheme.secondary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600)),
                ],
              ),
              const SizedBox(height: 12),
              ...myListings.map((l) => Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        color: AppTheme.cardBg,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: AppTheme.cardShadow),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                              color: AppTheme.primary.withOpacity(0.06),
                              borderRadius: BorderRadius.circular(10)),
                          clipBehavior: Clip.antiAlias,
                          child: Image.network(
                            l.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Icon(l.icon,
                                color: AppTheme.primary.withOpacity(0.3),
                                size: 22),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      color: AppTheme.textPrimary,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600)),
                              const SizedBox(height: 2),
                              Text('\$${l.price.toStringAsFixed(0)}',
                                  style: const TextStyle(
                                      color: AppTheme.secondary,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700)),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                              color: _statusColor(l.status).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6)),
                          child: Text(l.status.name,
                              style: TextStyle(
                                  color: _statusColor(l.status),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                  )),
              const SizedBox(height: 20),
              // Menu items
              const Text('Settings',
                  style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                    color: AppTheme.cardBg,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: AppTheme.cardShadow),
                child: Column(
                  children: [
                    _menuItem(Icons.account_balance_wallet_rounded,
                        'Payment Methods', AppTheme.secondary),
                    _divider(),
                    _menuItem(Icons.local_shipping_rounded,
                        'Shipping Addresses', AppTheme.accent),
                    _divider(),
                    _menuItem(Icons.notifications_rounded, 'Notifications',
                        AppTheme.primary),
                    _divider(),
                    _menuItem(Icons.security_rounded, 'Privacy & Security',
                        AppTheme.primaryLight),
                    _divider(),
                    _menuItem(Icons.help_outline_rounded, 'Help Center',
                        AppTheme.textSecondary),
                    _divider(),
                    _menuItem(
                        Icons.logout_rounded, 'Sign Out', AppTheme.danger),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Center(
                  child: Text('TradeLoop v1.0.0',
                      style: TextStyle(
                          color: AppTheme.textSecondary.withOpacity(0.5),
                          fontSize: 11))),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statBox(String value, String label, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
            color: AppTheme.cardBg,
            borderRadius: BorderRadius.circular(14),
            boxShadow: AppTheme.cardShadow),
        child: Column(
          children: [
            Icon(icon, color: AppTheme.secondary, size: 20),
            const SizedBox(height: 8),
            Text(value,
                style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 2),
            Text(label,
                style: const TextStyle(
                    color: AppTheme.textSecondary, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(IconData icon, String label, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: color, size: 17),
          ),
          const SizedBox(width: 12),
          Expanded(
              child: Text(label,
                  style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 13,
                      fontWeight: FontWeight.w500))),
          const Icon(Icons.chevron_right_rounded,
              color: AppTheme.textSecondary, size: 18),
        ],
      ),
    );
  }

  Widget _divider() =>
      Divider(color: AppTheme.divider, height: 1, indent: 60, endIndent: 14);

  Color _statusColor(ListingStatus status) {
    switch (status) {
      case ListingStatus.active:
        return AppTheme.secondary;
      case ListingStatus.sold:
        return AppTheme.textSecondary;
      case ListingStatus.pending:
        return AppTheme.accent;
      case ListingStatus.watching:
        return AppTheme.primary;
    }
  }
}
