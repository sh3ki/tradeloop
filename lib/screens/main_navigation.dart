import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'browse_screen.dart';
import 'insights_screen.dart';
import 'watchlist_screen.dart';
import 'messages_screen.dart';
import 'profile_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _index = 0;

  final _screens = const [
    BrowseScreen(),
    InsightsScreen(),
    WatchlistScreen(),
    MessagesScreen(),
    ProfileScreen(),
  ];

  static const _items = [
    (icon: Icons.storefront_rounded, label: 'Home'),
    (icon: Icons.auto_graph_rounded, label: 'Insights'),
    (icon: Icons.bookmark_rounded, label: 'Watchlist'),
    (icon: Icons.chat_bubble_rounded, label: 'Messages'),
    (icon: Icons.person_rounded, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppTheme.cardBg,
          border: Border(top: BorderSide(color: AppTheme.divider)),
        ),
        padding: const EdgeInsets.fromLTRB(6, 6, 6, 8),
        child: SafeArea(
          top: false,
          child: Row(
            children: List.generate(_items.length, (i) {
              final item = _items[i];
              final active = _index == i;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _index = i),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: active
                          ? const LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Color(0xFFEAF9F0), Color(0xFFFFFFFF)],
                            )
                          : null,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          height: 3,
                          width: active ? 24 : 0,
                          margin: const EdgeInsets.only(bottom: 7),
                          decoration: BoxDecoration(
                            color: AppTheme.secondary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        Icon(
                          item.icon,
                          size: 21,
                          color: active
                              ? AppTheme.secondary
                              : AppTheme.textSecondary,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item.label,
                          style: TextStyle(
                            color: active
                                ? AppTheme.textPrimary
                                : AppTheme.textSecondary,
                            fontSize: 11,
                            fontWeight:
                                active ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
