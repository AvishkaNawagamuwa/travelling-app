class Guide {
  final String id;
  final String userId;
  final String name;
  final String photoUrl;
  final String nicPhoto;
  final String licensePhoto;
  final String vehiclePhoto;
  final String facePhoto;
  final List<String> languages;
  final double rating;
  final int reviewsCount;
  final bool isAvailable;
  final String vehicleType;
  final double? latitude;
  final double? longitude;
  final String? description;
  final double? pricePerDay;

  Guide({
    required this.id,
    required this.userId,
    required this.name,
    required this.photoUrl,
    required this.nicPhoto,
    required this.licensePhoto,
    required this.vehiclePhoto,
    required this.facePhoto,
    required this.languages,
    required this.rating,
    required this.reviewsCount,
    required this.isAvailable,
    required this.vehicleType,
    this.latitude,
    this.longitude,
    this.description,
    this.pricePerDay,
  });

  factory Guide.fromFirestore(Map<String, dynamic> data, String id) {
    return Guide(
      id: id,
      userId: data['userId'] ?? '',
      name: data['name'] ?? '',
      photoUrl: data['photoUrl'] ?? '',
      nicPhoto: data['nicPhoto'] ?? '',
      licensePhoto: data['licensePhoto'] ?? '',
      vehiclePhoto: data['vehiclePhoto'] ?? '',
      facePhoto: data['facePhoto'] ?? '',
      languages: List<String>.from(data['languages'] ?? []),
      rating: (data['rating'] ?? 0.0).toDouble(),
      reviewsCount: data['reviewsCount'] ?? 0,
      isAvailable: data['isAvailable'] ?? false,
      vehicleType: data['vehicleType'] ?? '',
      latitude: data['location']?['_lat'],
      longitude: data['location']?['_long'],
      description: data['description'],
      pricePerDay: data['pricePerDay']?.toDouble(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'name': name,
      'photoUrl': photoUrl,
      'nicPhoto': nicPhoto,
      'licensePhoto': licensePhoto,
      'vehiclePhoto': vehiclePhoto,
      'facePhoto': facePhoto,
      'languages': languages,
      'rating': rating,
      'reviewsCount': reviewsCount,
      'isAvailable': isAvailable,
      'vehicleType': vehicleType,
      if (latitude != null && longitude != null)
        'location': {
          '_lat': latitude,
          '_long': longitude,
        },
      if (description != null) 'description': description,
      if (pricePerDay != null) 'pricePerDay': pricePerDay,
    };
  }
}
