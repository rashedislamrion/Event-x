/// User role enum for distinguishing between guest, normal user, and company users.
enum UserRole { guest, user, company }

/// App-level user model for authentication state management.
/// This is separate from [UserModel] which is used for profile display.
class AppUser {
  final String id;
  final String name;
  final String phone;
  final String? email;
  final UserRole role;
  final String? companyName;
  final String? businessRegistration;
  
  // NEW NID fields
  final bool isNIDVerified;
  final String? nidNumber;
  final String? nidName;
  final DateTime? nidDateOfBirth;
  final String? nidImageUrl;
  final DateTime? nidVerifiedAt;
  final int ticketsPurchasedCount;

  const AppUser({
    required this.id,
    required this.name,
    required this.phone,
    this.email,
    required this.role,
    this.companyName,
    this.businessRegistration,
    this.isNIDVerified = false,
    this.nidNumber,
    this.nidName,
    this.nidDateOfBirth,
    this.nidImageUrl,
    this.nidVerifiedAt,
    this.ticketsPurchasedCount = 0,
  });

  bool get isCompany => role == UserRole.company;
  bool get isGuest => role == UserRole.guest;
  bool get canAccessDashboard => role == UserRole.company;

  // NEW helper methods
  bool get canPurchaseTickets => 
      !isNIDVerified || ticketsPurchasedCount < 2;
  
  int get remainingTicketAllowance => 
      isNIDVerified ? (2 - ticketsPurchasedCount).clamp(0, 2) : 999;
  
  String get verificationStatus {
    if (!isNIDVerified) return 'Unverified';
    return 'Verified';
  }

  AppUser copyWith({
    String? id,
    String? name,
    String? phone,
    String? email,
    UserRole? role,
    String? companyName,
    String? businessRegistration,
    bool? isNIDVerified,
    String? nidNumber,
    String? nidName,
    DateTime? nidDateOfBirth,
    String? nidImageUrl,
    DateTime? nidVerifiedAt,
    int? ticketsPurchasedCount,
  }) {
    return AppUser(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      role: role ?? this.role,
      companyName: companyName ?? this.companyName,
      businessRegistration: businessRegistration ?? this.businessRegistration,
      isNIDVerified: isNIDVerified ?? this.isNIDVerified,
      nidNumber: nidNumber ?? this.nidNumber,
      nidName: nidName ?? this.nidName,
      nidDateOfBirth: nidDateOfBirth ?? this.nidDateOfBirth,
      nidImageUrl: nidImageUrl ?? this.nidImageUrl,
      nidVerifiedAt: nidVerifiedAt ?? this.nidVerifiedAt,
      ticketsPurchasedCount: ticketsPurchasedCount ?? this.ticketsPurchasedCount,
    );
  }
}
