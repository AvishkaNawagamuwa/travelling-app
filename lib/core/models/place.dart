class Place {
  final String id;
  final String name;
  final String district;
  final String category;
  final double latitude;
  final double longitude;
  final double rating;
  final int reviewsCount;
  final double distance;
  final List<String> photos;
  final String aiSummary;
  final Map<String, dynamic>? prosAndCons;

  Place({
    required this.id,
    required this.name,
    required this.district,
    required this.category,
    required this.latitude,
    required this.longitude,
    required this.rating,
    required this.reviewsCount,
    required this.distance,
    required this.photos,
    required this.aiSummary,
    this.prosAndCons,
  });

  factory Place.fromFirestore(Map<String, dynamic> data, String id, double distance) {
    return Place(
      id: id,
      name: data['name'] ?? '',
      district: data['district'] ?? '',
      category: data['category'] ?? '',
      latitude: data['location']?['_lat'] ?? 0.0,
      longitude: data['location']?['_long'] ?? 0.0,
      rating: (data['rating'] ?? 0.0).toDouble(),
      reviewsCount: data['reviewsCount'] ?? 0,
      distance: distance,
      photos: List<String>.from(data['photos'] ?? []),
      aiSummary: data['aiSummary'] ?? '',
      prosAndCons: data['prosAndCons'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'district': district,
      'category': category,
      'location': {
        '_lat': latitude,
        '_long': longitude,
      },
      'rating': rating,
      'reviewsCount': reviewsCount,
      'photos': photos,
      'aiSummary': aiSummary,
      if (prosAndCons != null) 'prosAndCons': prosAndCons,
    };
  }
}
