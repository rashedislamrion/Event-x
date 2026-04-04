import 'event_model.dart';

enum PaymentType { mobileWallet, creditCard, debitCard }

class PaymentMethod {
  final String id;
  final String name;
  final String maskedNumber;
  final String? expiryDate;
  final PaymentType type;
  final String
  iconAsset; // Can be an icon name or URL depending on implementation
  bool isSelected;

  PaymentMethod({
    required this.id,
    required this.name,
    required this.maskedNumber,
    this.expiryDate,
    required this.type,
    required this.iconAsset,
    this.isSelected = false,
  });
}

class Transaction {
  final String id;
  final String title;
  final DateTime date;
  final double amount;
  final bool isCredit;
  final String? iconUrl;

  Transaction({
    required this.id,
    required this.title,
    required this.date,
    required this.amount,
    required this.isCredit,
    this.iconUrl,
  });
}

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final DateTime timestamp;
  final String iconType;
  bool isRead;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.iconType,
    this.isRead = false,
  });
}

class FavoriteEvent extends Event {
  final bool isPast;
  bool isFavorited;

  FavoriteEvent({
    required super.id,
    required super.title,
    required super.venue,
    required super.date,
    super.month,
    required super.time,
    required super.location,
    required super.price,
    required super.imageUrl,
    required super.goingCount,
    required super.friendsCount,
    required super.description,
    required super.categories,
    required super.organizerName,
    required super.organizerEventsCount,
    required super.organizerFollowersCount,
    super.organizerImageUrl,
    required super.likes,
    required super.comments,
    super.isLiked,
    required this.isPast,
    this.isFavorited = true,
  });

  factory FavoriteEvent.fromEvent(
    Event event, {
    required bool isPast,
    bool isFavorited = true,
  }) {
    return FavoriteEvent(
      id: event.id,
      title: event.title,
      venue: event.venue,
      date: event.date,
      month: event.month,
      time: event.time,
      location: event.location,
      price: event.price,
      imageUrl: event.imageUrl,
      goingCount: event.goingCount,
      friendsCount: event.friendsCount,
      description: event.description,
      categories: event.categories,
      organizerName: event.organizerName,
      organizerEventsCount: event.organizerEventsCount,
      organizerFollowersCount: event.organizerFollowersCount,
      organizerImageUrl: event.organizerImageUrl,
      likes: event.likes,
      comments: event.comments,
      isLiked: event.isLiked,
      isPast: isPast,
      isFavorited: isFavorited,
    );
  }
}

class Friend {
  final String id;
  final String name;
  final String username;
  final String? avatarUrl;
  bool isSelected;

  Friend({
    required this.id,
    required this.name,
    required this.username,
    this.avatarUrl,
    this.isSelected = false,
  });
}
