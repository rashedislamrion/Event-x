class UserModel {
  final String name;
  final String username;
  final String memberSince;
  final int eventsCount;
  final int ticketsCount;
  final int followingCount;
  final String? avatarUrl;

  UserModel({
    required this.name,
    required this.username,
    required this.memberSince,
    required this.eventsCount,
    required this.ticketsCount,
    required this.followingCount,
    this.avatarUrl,
  });
}

// Dummy Data
final UserModel currentUser = UserModel(
  name: "Ayan Ahmed",
  username: "@ayan_dhaka",
  memberSince: "2023",
  eventsCount: 14,
  ticketsCount: 3,
  followingCount: 258,
  avatarUrl: null, // Placeholder will be used
);
