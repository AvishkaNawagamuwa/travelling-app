import 'package:cloud_firestore/cloud_firestore.dart';

class GuideModel {
  final String id;
  final String userId;
  final String name;
  final String? photoUrl;
  final String nicPhoto;
  final String licensePhoto;
  final String vehiclePhoto;
  final String? facePhoto;
  final List<String> languages; // English, Sinhala, Tamil, Russian, etc.
  final String vehicleType; // Van, Car, Tuktuk, etc.
  final String? vehicleNumber;
  final String bio;
  final double rating;
  final int totalTrips;
  final int reviewsCount;
  final bool isAvailable;
  final bool isVerified;
  final double? pricePerDay;
  final List<String> specializations; // Wildlife, History, Adventure, etc.
  final GeoPoint? currentLocation;
  final DateTime createdAt;
  final DateTime updatedAt;

  GuideModel({
    required this.id,
    required this.userId,
    required this.name,
    this.photoUrl,
    required this.nicPhoto,
    required this.licensePhoto,
    required this.vehiclePhoto,
    this.facePhoto,
    required this.languages,
    required this.vehicleType,
    this.vehicleNumber,
    this.bio = '',
    this.rating = 0.0,
    this.totalTrips = 0,
    this.reviewsCount = 0,
    this.isAvailable = true,
    this.isVerified = false,
    this.pricePerDay,
    this.specializations = const [],
    this.currentLocation,
    required this.createdAt,
    required this.updatedAt,
  });

  factory GuideModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return GuideModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      name: data['name'] ?? '',
      photoUrl: data['photoUrl'],
      nicPhoto: data['nicPhoto'] ?? '',
      licensePhoto: data['licensePhoto'] ?? '',
      vehiclePhoto: data['vehiclePhoto'] ?? '',
      facePhoto: data['facePhoto'],
      languages: data['languages'] != null ? List<String>.from(data['languages']) : [],
      vehicleType: data['vehicleType'] ?? '',
      vehicleNumber: data['vehicleNumber'],
      bio: data['bio'] ?? '',
      rating: (data['rating'] ?? 0).toDouble(),
      totalTrips: data['totalTrips'] ?? 0,
      reviewsCount: data['reviewsCount'] ?? 0,
      isAvailable: data['isAvailable'] ?? true,
      isVerified: data['isVerified'] ?? false,
      pricePerDay: data['pricePerDay']?.toDouble(),
      specializations: data['specializations'] != null 
          ? List<String>.from(data['specializations']) 
          : [],
      currentLocation: data['currentLocation'] as GeoPoint?,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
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
      'vehicleType': vehicleType,
      'vehicleNumber': vehicleNumber,
      'bio': bio,
      'rating': rating,
      'totalTrips': totalTrips,
      'reviewsCount': reviewsCount,
      'isAvailable': isAvailable,
      'isVerified': isVerified,
      'pricePerDay': pricePerDay,
      'specializations': specializations,
      'currentLocation': currentLocation,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  GuideModel copyWith({
    bool? isAvailable,
    GeoPoint? currentLocation,
    double? rating,
    int? totalTrips,
    int? reviewsCount,
  }) {
    return GuideModel(
      id: id,
      userId: userId,
      name: name,
      photoUrl: photoUrl,
      nicPhoto: nicPhoto,
      licensePhoto: licensePhoto,
      vehiclePhoto: vehiclePhoto,
      facePhoto: facePhoto,
      languages: languages,
      vehicleType: vehicleType,
      vehicleNumber: vehicleNumber,
      bio: bio,
      rating: rating ?? this.rating,
      totalTrips: totalTrips ?? this.totalTrips,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      isAvailable: isAvailable ?? this.isAvailable,
      isVerified: isVerified,
      pricePerDay: pricePerDay,
      specializations: specializations,
      currentLocation: currentLocation ?? this.currentLocation,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }
}
