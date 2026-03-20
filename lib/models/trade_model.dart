import 'package:flutter/material.dart';

enum ListingCategory {
  electronics,
  fashion,
  sports,
  books,
  home,
  vehicles,
  art,
  collectibles
}

enum ListingStatus { active, sold, pending, watching }

extension ListingCategoryExt on ListingCategory {
  String get label {
    switch (this) {
      case ListingCategory.electronics:
        return 'Electronics';
      case ListingCategory.fashion:
        return 'Fashion';
      case ListingCategory.sports:
        return 'Sports';
      case ListingCategory.books:
        return 'Books';
      case ListingCategory.home:
        return 'Home';
      case ListingCategory.vehicles:
        return 'Vehicles';
      case ListingCategory.art:
        return 'Art';
      case ListingCategory.collectibles:
        return 'Collectibles';
    }
  }

  IconData get icon {
    switch (this) {
      case ListingCategory.electronics:
        return Icons.laptop_mac_rounded;
      case ListingCategory.fashion:
        return Icons.checkroom_rounded;
      case ListingCategory.sports:
        return Icons.sports_soccer_rounded;
      case ListingCategory.books:
        return Icons.menu_book_rounded;
      case ListingCategory.home:
        return Icons.home_rounded;
      case ListingCategory.vehicles:
        return Icons.directions_car_rounded;
      case ListingCategory.art:
        return Icons.palette_rounded;
      case ListingCategory.collectibles:
        return Icons.emoji_events_rounded;
    }
  }
}

class TradeUser {
  final String id;
  final String name;
  final String initials;
  final String photoUrl;
  final double rating;
  final int reviews;
  final bool verified;

  const TradeUser({
    required this.id,
    required this.name,
    required this.initials,
    required this.photoUrl,
    required this.rating,
    required this.reviews,
    this.verified = false,
  });
}

class Listing {
  final String id;
  final String title;
  final String description;
  final double price;
  final double? originalPrice;
  final ListingCategory category;
  final ListingStatus status;
  final TradeUser seller;
  final IconData icon;
  final String imageUrl;
  final int views;
  final int watchlistCount;
  final String postedAt;
  final bool isFeatured;
  bool isWatching;

  Listing({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.category,
    required this.status,
    required this.seller,
    required this.icon,
    required this.imageUrl,
    this.views = 0,
    this.watchlistCount = 0,
    required this.postedAt,
    this.isFeatured = false,
    this.isWatching = false,
  });

  double? get discount => originalPrice != null
      ? ((originalPrice! - price) / originalPrice! * 100)
      : null;
}

class ChatMessage {
  final String id;
  final String senderId;
  final String text;
  final String time;
  final bool isRead;

  const ChatMessage({
    required this.id,
    required this.senderId,
    required this.text,
    required this.time,
    this.isRead = true,
  });
}

class Conversation {
  final String id;
  final TradeUser user;
  final Listing listing;
  final List<ChatMessage> messages;
  final int unreadCount;

  const Conversation({
    required this.id,
    required this.user,
    required this.listing,
    required this.messages,
    this.unreadCount = 0,
  });

  ChatMessage? get lastMessage => messages.isNotEmpty ? messages.last : null;
}
