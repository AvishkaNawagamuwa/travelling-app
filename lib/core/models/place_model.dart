import 'package:cloud_firestore/cloud_firestore.dart';

class PlaceModel {
  final String id;
  final String name;
  final String district;
  final String category; // Rivers, Temples, Beaches, Wildlife, Hotels, Waterfalls
  final GeoPoint location;
  final double? rating;
  final int reviewsCount;
  final String? description;
  final List<String> photos;
  final String? address;
  final List<String> tags;
  final Map<String, dynamic>? aiSummary; // Pros, cons, best time, etc.
  final bool isVerified;
  final DateTime createdAt;
  final DateTime updatedAt;

  PlaceModel({
    required this.id,
    required this.name,
    required this.district,
    required this.category,
    required this.location,
    this.rating,
    this.reviewsCount = 0,
    this.description,
    this.photos = const [],
    this.address,
    this.tags = const [],
    this.aiSummary,
    this.isVerified = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PlaceModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return PlaceModel(
      id: doc.id,
      name: data['name'] ?? '',
      district: data['district'] ?? '',
      category: data['category'] ?? '',
      location: data['location'] as GeoPoint,
      rating: data['rating']?.toDouble(),
      reviewsCount: data['reviewsCount'] ?? 0,
      description: data['description'],
      photos: data['photos'] != null ? List<String>.from(data['photos']) : [],
      address: data['address'],
      tags: data['tags'] != null ? List<String>.from(data['tags']) : [],
      aiSummary: data['aiSummary'],
      isVerified: data['isVerified'] ?? false,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'district': district,
      'category': category,
      'location': location,
      'rating': rating,
      'reviewsCount': reviewsCount,
      'description': description,
      'photos': photos,
      'address': address,
      'tags': tags,
      'aiSummary': aiSummary,
      'isVerified': isVerified,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  double distanceFrom(double lat, double lon) {
    // Simple distance calculation (can be improved with geoflutterfire)
    const double earthRadius = 6371; // km
    final double dLat = _toRadians(lat - location.latitude);
    final double dLon = _toRadians(lon - location.longitude);
    
    final double a = 
      (dLat / 2).sin() * (dLat / 2).sin() +
      _toRadians(location.latitude).cos() * 
      _toRadians(lat).cos() *
      (dLon / 2).sin() * (dLon / 2).sin();
    
    final double c = 2 * (a.sqrt()).atan2((1 - a).sqrt());
    return earthRadius * c;
  }

  double _toRadians(double degree) {
    return degree * 3.14159265359 / 180;
  }
}
