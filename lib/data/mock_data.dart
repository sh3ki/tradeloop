import '../models/trade_model.dart';

class MockData {
  MockData._();

  static const TradeUser selfUser = TradeUser(
    id: 'u0', name: 'Jordan Markets', avatar: '🧑', rating: 4.9, reviews: 87, verified: true,
  );

  static const List<TradeUser> users = [
    TradeUser(id: 'u1', name: 'Alice Trades', avatar: '👩', rating: 4.8, reviews: 124, verified: true),
    TradeUser(id: 'u2', name: 'Bob Seller', avatar: '👨', rating: 4.5, reviews: 56),
    TradeUser(id: 'u3', name: 'Carol Shop', avatar: '👩‍🦱', rating: 4.9, reviews: 211, verified: true),
    TradeUser(id: 'u4', name: 'Dave Deals', avatar: '👨‍🦲', rating: 4.2, reviews: 33),
    TradeUser(id: 'u5', name: 'Eve Market', avatar: '👩‍🦰', rating: 4.7, reviews: 89, verified: true),
    TradeUser(id: 'u6', name: 'Frank Trade', avatar: '🧔', rating: 4.3, reviews: 45),
  ];

  static List<Listing> get listings => [
    Listing(id: 'l1', title: 'MacBook Pro 14" M3', description: 'Like new, barely used. 16GB RAM, 512 SSD. Original box included.', price: 1599, originalPrice: 1999, category: ListingCategory.electronics, status: ListingStatus.active, seller: users[0], emoji: '💻', views: 342, watchlistCount: 28, postedAt: '2h ago', isFeatured: true),
    Listing(id: 'l2', title: 'Nike Air Jordan 1 Retro', description: 'Size US 10, worn twice. Great condition. No creasing.', price: 280, originalPrice: 350, category: ListingCategory.fashion, status: ListingStatus.active, seller: users[1], emoji: '👟', views: 215, watchlistCount: 41, postedAt: '5h ago'),
    Listing(id: 'l3', title: 'Vintage Acoustic Guitar', description: 'Martin D-28 from the 90s. Great tone, minor wear. Includes case.', price: 1200, category: ListingCategory.art, status: ListingStatus.active, seller: users[2], emoji: '🎸', views: 189, watchlistCount: 17, postedAt: '1d ago', isFeatured: true),
    Listing(id: 'l4', title: 'Tesla Model 3 2022', description: 'Long Range AWD, full self-driving. 45k miles. One owner.', price: 35000, originalPrice: 42000, category: ListingCategory.vehicles, status: ListingStatus.active, seller: users[3], emoji: '🚗', views: 521, watchlistCount: 64, postedAt: '3h ago'),
    Listing(id: 'l5', title: 'Sony WH-1000XM5 Headphones', description: 'Industry-leading noise cancellation. Barely used, full accessories.', price: 249, originalPrice: 399, category: ListingCategory.electronics, status: ListingStatus.active, seller: users[4], emoji: '🎧', views: 178, watchlistCount: 22, postedAt: '6h ago'),
    Listing(id: 'l6', title: 'Lego Millennium Falcon', description: '7541 piece set, fully assembled, display only. Never played.', price: 750, originalPrice: 849, category: ListingCategory.collectibles, status: ListingStatus.active, seller: users[5], emoji: '🚀', views: 290, watchlistCount: 35, postedAt: '2d ago'),
    Listing(id: 'l7', title: 'Peloton Bike+', description: 'With 1yr subscription remaining. Excellent condition.', price: 1800, originalPrice: 2495, category: ListingCategory.sports, status: ListingStatus.active, seller: users[0], emoji: '🚴', views: 156, watchlistCount: 12, postedAt: '4h ago'),
    Listing(id: 'l8', title: 'Canon EOS R6 Mark II', description: 'Body only, 1500 actuations. Mint condition with warranty.', price: 2200, category: ListingCategory.electronics, status: ListingStatus.active, seller: users[1], emoji: '📷', views: 267, watchlistCount: 46, postedAt: '1d ago'),
    Listing(id: 'l9', title: 'The Design of Everyday Things', description: 'Classic book bundle — 8 UX/design books in great condition.', price: 45, category: ListingCategory.books, status: ListingStatus.active, seller: users[2], emoji: '📚', views: 88, watchlistCount: 9, postedAt: '3d ago'),
    Listing(id: 'l10', title: 'Handwoven Persian Rug 8x10', description: 'Authentic wool, geometric pattern. 50+ years old. No damage.', price: 2800, category: ListingCategory.home, status: ListingStatus.active, seller: users[3], emoji: '🏡', views: 143, watchlistCount: 19, postedAt: '5d ago'),
    Listing(id: 'l11', title: 'iPad Pro 12.9" M2', description: 'Space Gray 256GB WiFi + Pencil. Barely used, like new.', price: 999, originalPrice: 1299, category: ListingCategory.electronics, status: ListingStatus.pending, seller: users[4], emoji: '📱', views: 312, watchlistCount: 38, postedAt: '30m ago', isFeatured: true),
    Listing(id: 'l12', title: 'Vintage Rolex Submariner', description: '1970s Submariner, all original parts. Papers and box included.', price: 18500, category: ListingCategory.collectibles, status: ListingStatus.active, seller: users[5], emoji: '⌚', views: 489, watchlistCount: 72, postedAt: '1h ago', isFeatured: true),
  ];

  static List<Listing> get watchlist => listings.where((l) => l.id == 'l1' || l.id == 'l4' || l.id == 'l11').toList();

  static List<Conversation> get conversations => [
    Conversation(id: 'c1', user: users[0], listing: listings[0], messages: [
      const ChatMessage(id: 'm1', senderId: 'u1', text: 'Hi! Is the MacBook still available?', time: '10:30 AM'),
      const ChatMessage(id: 'm2', senderId: 'u0', text: 'Yes it is! Excellent condition.', time: '10:32 AM'),
      const ChatMessage(id: 'm3', senderId: 'u1', text: 'Would you take 1500 for it?', time: '10:35 AM'),
    ], unreadCount: 1),
    Conversation(id: 'c2', user: users[2], listing: listings[2], messages: [
      const ChatMessage(id: 'm4', senderId: 'u3', text: 'Love this guitar! Can you ship?', time: 'Yesterday'),
      const ChatMessage(id: 'm5', senderId: 'u0', text: "Yes, I can ship nationwide.", time: 'Yesterday'),
    ]),
    Conversation(id: 'c3', user: users[4], listing: listings[10], messages: [
      const ChatMessage(id: 'm6', senderId: 'u5', text: 'Is the iPad unlocked?', time: '2d ago'),
    ], unreadCount: 1),
  ];

  static const List<String> categories = ['All', 'Electronics', 'Fashion', 'Sports', 'Books', 'Home', 'Vehicles', 'Art', 'Collectibles'];

  static List<Listing> get myListings => [listings[3], listings[6]];
}
