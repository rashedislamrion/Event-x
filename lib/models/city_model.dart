class City {
  final String id;
  final String name;
  final String country;
  final double latitude;
  final double longitude;
  final bool isPopular;

  const City({
    required this.id,
    required this.name,
    this.country = 'Bangladesh',
    required this.latitude,
    required this.longitude,
    this.isPopular = false,
  });
}

// Dummy data
final List<City> cities = [
  // Popular
  const City(
    id: '1',
    name: 'Dhaka',
    latitude: 23.8103,
    longitude: 90.4125,
    isPopular: true,
  ),
  const City(
    id: '2',
    name: 'Chittagong',
    latitude: 22.3569,
    longitude: 91.7832,
    isPopular: true,
  ),
  const City(
    id: '3',
    name: 'Sylhet',
    latitude: 24.8949,
    longitude: 91.8687,
    isPopular: true,
  ),
  const City(
    id: '4',
    name: 'Rajshahi',
    latitude: 24.3745,
    longitude: 88.6042,
    isPopular: true,
  ),
  const City(
    id: '5',
    name: 'Khulna',
    latitude: 22.8456,
    longitude: 89.5403,
    isPopular: true,
  ),

  // Other
  const City(
    id: '6',
    name: 'Barisal',
    latitude: 22.7010,
    longitude: 90.3535,
    isPopular: false,
  ),
  const City(
    id: '7',
    name: 'Rangpur',
    latitude: 25.7439,
    longitude: 89.2752,
    isPopular: false,
  ),
  const City(
    id: '8',
    name: 'Mymensingh',
    latitude: 24.7471,
    longitude: 90.4203,
    isPopular: false,
  ),
  const City(
    id: '9',
    name: 'Comilla',
    latitude: 23.4607,
    longitude: 91.1809,
    isPopular: false,
  ),
];
