import 'package:flutter/material.dart';

// Simple data classes (no packages needed)

enum FriendStatus { online, studying, offline }

class MockFriend {
  final String name;
  final String avatarLetter; // single letter for CircleAvatar
  final FriendStatus status;
  final Color avatarColor;

  const MockFriend({
    required this.name,
    required this.avatarLetter,
    required this.status,
    required this.avatarColor,
  });

  bool get isOnline => status != FriendStatus.offline;
}

class RewardItem {
  final String name;
  final String emoji;
  final int price;
  final bool isVoucher; // true = real-world voucher, false = virtual item

  const RewardItem({
    required this.name,
    required this.emoji,
    required this.price,
    required this.isVoucher,
  });
}

// --- Static Mock Data ---

class MockData {
  // User
  static const String userName = 'Trung';
  static const int userPoints = 2450;

  // Friends currently in session (shown on timer screen)
  static const List<MockFriend> activeFriends = [
    MockFriend(name: 'Linh', avatarLetter: 'L', status: FriendStatus.online, avatarColor: Color(0xFF6C5CE7)),
    MockFriend(name: 'Minh', avatarLetter: 'M', status: FriendStatus.online, avatarColor: Color(0xFF00B894)),
    MockFriend(name: 'Hà', avatarLetter: 'H', status: FriendStatus.online, avatarColor: Color(0xFFE17055)),
  ];

  // Mutable room members — starts empty, populated via invite
  static final List<MockFriend> roomMembers = [];

  // All friends (shown on study room screen)
  static const List<MockFriend> allFriends = [
    MockFriend(name: 'Linh Nguyễn', avatarLetter: 'L', status: FriendStatus.studying, avatarColor: Color(0xFF6C5CE7)),
    MockFriend(name: 'Minh Trần', avatarLetter: 'M', status: FriendStatus.online, avatarColor: Color(0xFF00B894)),
    MockFriend(name: 'Hà Phạm', avatarLetter: 'H', status: FriendStatus.studying, avatarColor: Color(0xFFE17055)),
    MockFriend(name: 'Đức Lê', avatarLetter: 'Đ', status: FriendStatus.offline, avatarColor: Color(0xFF636E72)),
    MockFriend(name: 'Trang Vũ', avatarLetter: 'T', status: FriendStatus.online, avatarColor: Color(0xFFFD79A8)),
    MockFriend(name: 'Khoa Hoàng', avatarLetter: 'K', status: FriendStatus.offline, avatarColor: Color(0xFF74B9FF)),
    MockFriend(name: 'Vy Đỗ', avatarLetter: 'V', status: FriendStatus.online, avatarColor: Color(0xFFFFC048)),
  ];

  // Virtual items (cheap)
  static const List<RewardItem> virtualItems = [
    RewardItem(name: 'Avatar Mèo', emoji: '🐱', price: 150, isVoucher: false),
    RewardItem(name: 'Khung Hồ Sơ', emoji: '🖼️', price: 200, isVoucher: false),
    RewardItem(name: 'Nhạc Nền Lo-fi', emoji: '🎵', price: 300, isVoucher: false),
    RewardItem(name: 'Sticker Cầu Vồng', emoji: '🌈', price: 80, isVoucher: false),
  ];

  // Real-world vouchers (expensive)
  static const List<RewardItem> realVouchers = [
    RewardItem(name: 'Giảm 20% Tại Mixue', emoji: '🧋', price: 5000, isVoucher: true),
    RewardItem(name: 'Vé Xem Phim CGV', emoji: '🎬', price: 20000, isVoucher: true),
    RewardItem(name: 'Giảm 50K Trên Shopee Food', emoji: '🍔', price: 8000, isVoucher: true),
    RewardItem(name: 'Giảm 30% Trên Grab', emoji: '🛵', price: 6000, isVoucher: true),
    RewardItem(name: 'Spotify 1 Tháng', emoji: '🎧', price: 12000, isVoucher: true),
  ];
}
