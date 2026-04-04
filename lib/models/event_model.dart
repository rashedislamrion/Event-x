class Event {
  final String id;
  final String title;
  final String venue;
  final String date; // Changed to full date string like "Friday, Oct 14"
  final String? month; // Keep for backward compatibility if needed
  final String time;
  final String location;
  final int price;
  final String imageUrl;
  final int goingCount;
  final int friendsCount;
  final String description;
  final List<String> categories;
  final String organizerName;
  final int organizerEventsCount;
  final int organizerFollowersCount;
  final String? organizerImageUrl;
  final int likes;
  final int comments;
  bool isLiked;

  Event({
    required this.id,
    required this.title,
    required this.venue,
    required this.date,
    this.month,
    required this.time,
    required this.location,
    required this.price,
    required this.imageUrl,
    required this.goingCount,
    required this.friendsCount,
    required this.description,
    required this.categories,
    required this.organizerName,
    required this.organizerEventsCount,
    required this.organizerFollowersCount,
    this.organizerImageUrl,
    required this.likes,
    required this.comments,
    this.isLiked = false,
  });
}

final List<Event> dummyEvents = [
  Event(
    id: '1',
    title: "Naveed's Comedy Club Special",
    categories: ["Comedy", "Live Show"],
    date: "Friday, Oct 14",
    time: "8:00 PM - 10:30 PM",
    venue: "Naveed's Comedy Club",
    location: "Gulshan 2, Dhaka",
    price: 500,
    goingCount: 2400,
    friendsCount: 52,
    description:
        "Get ready for a night of non-stop laughter! Naveed's finest stand-up comedians are coming together for a special showcase at Naveed's Comedy Club. Featuring raw, relatable, side-splitting punch lines that explore life, culture, and awkward public moments.",
    organizerName: "Dhaka Comedy Scene",
    organizerEventsCount: 15,
    organizerFollowersCount: 2400,
    imageUrl:
        "https://images.unsplash.com/photo-1585699324551-f6c309eedeca?w=800",
    likes: 2400,
    comments: 142,
    isLiked: true,
  ),
  Event(
    id: '2',
    title: "Coke Studio Bangla Live",
    categories: ["Concert", "Music"],
    date: "Saturday, Oct 24",
    time: "7:00 PM - 11:00 PM",
    venue: "Army Stadium",
    location: "Dhaka Cantonment",
    price: 500,
    goingCount: 12500,
    friendsCount: 248,
    description:
        "Experience the magic of Coke Studio Bangla live! Bangladesh's premier music platform brings together legendary artists for an unforgettable evening of fusion music.",
    organizerName: "Coke Studio Bangladesh",
    organizerEventsCount: 8,
    organizerFollowersCount: 50000,
    imageUrl:
        "https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=800",
    likes: 12500,
    comments: 1423,
  ),
];
