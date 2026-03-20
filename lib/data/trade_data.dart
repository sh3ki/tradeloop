import 'package:flutter/material.dart';
import '../models/trade_model.dart';

class TradeData {
  static final TradeUser currentUser = TradeUser(
    id: 'u0',
    name: 'Miguel Dela Cruz',
    initials: 'MD',
    photoUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
    rating: 4.9,
    reviews: 47,
    verified: true,
  );

  static final List<TradeUser> users = [
    const TradeUser(
        id: 'u1',
        name: 'Andrea Santos',
        initials: 'AS',
        photoUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
        rating: 4.8,
        reviews: 32,
        verified: true),
    const TradeUser(
        id: 'u2',
        name: 'Carlo Reyes',
        initials: 'CR',
        photoUrl: 'https://randomuser.me/api/portraits/men/41.jpg',
        rating: 4.6,
        reviews: 18,
        verified: true),
    const TradeUser(
        id: 'u3',
        name: 'Nina Villanueva',
        initials: 'NV',
        photoUrl: 'https://randomuser.me/api/portraits/women/57.jpg',
        rating: 4.3,
        reviews: 9),
    const TradeUser(
        id: 'u4',
        name: 'Paolo Mendoza',
        initials: 'PM',
        photoUrl: 'https://randomuser.me/api/portraits/men/52.jpg',
        rating: 4.7,
        reviews: 24,
        verified: true),
    const TradeUser(
        id: 'u5',
        name: 'Lara Bautista',
        initials: 'LB',
        photoUrl: 'https://randomuser.me/api/portraits/women/63.jpg',
        rating: 4.1,
        reviews: 6),
    const TradeUser(
        id: 'u6',
        name: 'Joshua Navarro',
        initials: 'JN',
        photoUrl: 'https://randomuser.me/api/portraits/men/68.jpg',
        rating: 4.9,
        reviews: 51,
        verified: true),
  ];

  static final List<Listing> listings = [
    Listing(
      id: 'l1',
      title: 'MacBook Pro M2 14"',
      description:
          'Like-new MacBook Pro M2 chip, 16GB RAM, 512GB SSD. Includes charger and original box. Minor cosmetic marks on the bottom. Battery cycle count under 50.',
      price: 1449,
      originalPrice: 1999,
      category: ListingCategory.electronics,
      status: ListingStatus.active,
      seller: users[0],
      icon: Icons.laptop_mac_rounded,
      imageUrl: 'https://loremflickr.com/1200/800/macbook,laptop',
      views: 342,
      watchlistCount: 28,
      postedAt: '2h ago',
      isFeatured: true,
    ),
    Listing(
      id: 'l2',
      title: 'Vintage Leather Messenger Bag',
      description:
          'Handcrafted Italian leather messenger bag. Rich patina from age. Brass buckles. Perfect for daily carry or as a statement piece.',
      price: 185,
      category: ListingCategory.fashion,
      status: ListingStatus.active,
      seller: users[1],
      icon: Icons.cases_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=1200&q=80',
      views: 98,
      watchlistCount: 12,
      postedAt: '5h ago',
    ),
    Listing(
      id: 'l3',
      title: 'Carbon Road Bike - 56cm',
      description:
          'Full carbon frame road bike with Shimano 105 groupset. Recently serviced. New chain and tires. Ready to ride.',
      price: 890,
      originalPrice: 1200,
      category: ListingCategory.sports,
      status: ListingStatus.active,
      seller: users[2],
      icon: Icons.pedal_bike_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1485965120184-e220f721d03e?auto=format&fit=crop&w=1200&q=80',
      views: 215,
      watchlistCount: 19,
      postedAt: '1d ago',
      isFeatured: true,
    ),
    Listing(
      id: 'l4',
      title: 'First Edition Hemingway Collection',
      description:
          'Set of 5 first edition Hemingway novels. Excellent condition with dust jackets. A rare find for any collector.',
      price: 2400,
      category: ListingCategory.books,
      status: ListingStatus.active,
      seller: users[3],
      icon: Icons.auto_stories_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?auto=format&fit=crop&w=1200&q=80',
      views: 67,
      watchlistCount: 8,
      postedAt: '3d ago',
    ),
    Listing(
      id: 'l5',
      title: 'Mid-Century Modern Desk',
      description:
          'Solid walnut desk from the 1960s. Danish design. Some minor wear consistent with age. All drawers function perfectly.',
      price: 650,
      originalPrice: 800,
      category: ListingCategory.home,
      status: ListingStatus.active,
      seller: users[4],
      icon: Icons.desk_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1519710164239-da123dc03ef4?auto=format&fit=crop&w=1200&q=80',
      views: 156,
      watchlistCount: 14,
      postedAt: '6h ago',
    ),
    Listing(
      id: 'l6',
      title: '2019 Vespa Primavera 150',
      description:
          'Low mileage Vespa in excellent condition. Only 3,200 miles. Includes rear rack. Perfect for city commuting.',
      price: 3200,
      originalPrice: 4500,
      category: ListingCategory.vehicles,
      status: ListingStatus.active,
      seller: users[5],
      icon: Icons.two_wheeler_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1558981806-ec527fa84c39?auto=format&fit=crop&w=1200&q=80',
      views: 403,
      watchlistCount: 31,
      postedAt: '12h ago',
      isFeatured: true,
    ),
    Listing(
      id: 'l7',
      title: 'Original Abstract Oil Painting',
      description:
          'Large 48x36 abstract oil on canvas. Vibrant colors with heavy impasto technique. Signed by the artist.',
      price: 780,
      category: ListingCategory.art,
      status: ListingStatus.active,
      seller: users[0],
      icon: Icons.brush_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1577083552431-6e5fd01aa342?auto=format&fit=crop&w=1200&q=80',
      views: 89,
      watchlistCount: 7,
      postedAt: '2d ago',
    ),
    Listing(
      id: 'l8',
      title: 'Rare 1952 Mickey Mantle Card',
      description:
          'PSA graded 7 Near Mint condition. A true centerpiece for any sports card collection.',
      price: 4500,
      category: ListingCategory.collectibles,
      status: ListingStatus.active,
      seller: users[1],
      icon: Icons.style_rounded,
      imageUrl: 'https://loremflickr.com/1200/800/baseball,card',
      views: 521,
      watchlistCount: 42,
      postedAt: '4h ago',
      isFeatured: true,
    ),
    Listing(
      id: 'l9',
      title: 'Sony WH-1000XM5 Headphones',
      description:
          'Barely used noise-canceling headphones. Includes all accessories and case. Superior sound quality.',
      price: 245,
      originalPrice: 399,
      category: ListingCategory.electronics,
      status: ListingStatus.active,
      seller: users[3],
      icon: Icons.headphones_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1583394838336-acd977736f90?auto=format&fit=crop&w=1200&q=80',
      views: 188,
      watchlistCount: 22,
      postedAt: '8h ago',
    ),
    Listing(
      id: 'l10',
      title: 'Designer Silk Scarf Collection',
      description:
          'Set of 3 designer scarves. Each features unique hand-painted patterns. Comes with branded boxes.',
      price: 320,
      category: ListingCategory.fashion,
      status: ListingStatus.active,
      seller: users[4],
      icon: Icons.dry_cleaning_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1483985988355-763728e1935b?auto=format&fit=crop&w=1200&q=80',
      views: 74,
      watchlistCount: 5,
      postedAt: '1d ago',
    ),
    Listing(
      id: 'l11',
      title: 'Electric Guitar + Amp Bundle',
      description:
          'Fender Stratocaster MIM with Fender Mustang GT40 amp. Guitar has been professionally set up. Gigbag included.',
      price: 680,
      originalPrice: 950,
      category: ListingCategory.collectibles,
      status: ListingStatus.active,
      seller: users[2],
      icon: Icons.music_note_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1510915361894-db8b60106cb1?auto=format&fit=crop&w=1200&q=80',
      views: 234,
      watchlistCount: 17,
      postedAt: '5d ago',
    ),
    Listing(
      id: 'l12',
      title: 'Handmade Ceramic Vase Set',
      description:
          'Set of 3 matching ceramic vases. Earth-tone glazes. Each piece is unique. Perfect for modern interiors.',
      price: 145,
      category: ListingCategory.home,
      status: ListingStatus.active,
      seller: users[5],
      icon: Icons.emoji_nature_rounded,
      imageUrl: 'https://loremflickr.com/1200/800/ceramic,vase',
      views: 61,
      watchlistCount: 4,
      postedAt: '2d ago',
    ),
  ];

  static final List<Conversation> conversations = [
    Conversation(
      id: 'c1',
      user: users[0],
      listing: listings[0],
      unreadCount: 2,
      messages: const [
        ChatMessage(
            id: 'm1',
            senderId: 'u0',
            text: 'Hi, is this still available?',
            time: '10:30 AM'),
        ChatMessage(
            id: 'm2',
            senderId: 'u1',
            text: 'Yes it is! Are you interested?',
            time: '10:32 AM'),
        ChatMessage(
            id: 'm3',
            senderId: 'u0',
            text: 'Very much so. Would you take \$1350?',
            time: '10:35 AM'),
        ChatMessage(
            id: 'm4',
            senderId: 'u1',
            text: 'I could do \$1400 since it includes the original box.',
            time: '10:38 AM',
            isRead: false),
        ChatMessage(
            id: 'm5',
            senderId: 'u1',
            text: 'Let me know if that works for you.',
            time: '10:38 AM',
            isRead: false),
      ],
    ),
    Conversation(
      id: 'c2',
      user: users[2],
      listing: listings[2],
      unreadCount: 0,
      messages: const [
        ChatMessage(
            id: 'm6',
            senderId: 'u3',
            text: 'What size frame is this?',
            time: '9:00 AM'),
        ChatMessage(
            id: 'm7',
            senderId: 'u0',
            text: 'It\'s a 56cm, good for riders between 5\'9" and 6\'1"',
            time: '9:15 AM'),
        ChatMessage(
            id: 'm8',
            senderId: 'u3',
            text: 'Perfect, I\'m 5\'11". When can I test ride?',
            time: '9:20 AM'),
      ],
    ),
    Conversation(
      id: 'c3',
      user: users[5],
      listing: listings[5],
      unreadCount: 1,
      messages: const [
        ChatMessage(
            id: 'm9',
            senderId: 'u0',
            text: 'Does it come with a helmet?',
            time: 'Yesterday'),
        ChatMessage(
            id: 'm10',
            senderId: 'u6',
            text: 'I can include one if we agree on the asking price.',
            time: 'Yesterday',
            isRead: false),
      ],
    ),
  ];
}
