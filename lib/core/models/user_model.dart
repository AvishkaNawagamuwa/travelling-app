import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String name;
  final String? email;
  final String? phoneNumber;
  final String? photoUrl;
  final String language; // 'en', 'si', 'ta'
  final bool isGuider;
  final bool isApproved; // For guider approval
  final DateTime createdAt;
  final DateTime updatedAt;
  
  // Guider specific fields
  final String? nicPhoto;
  final String? licensePhoto;
  final String? vehiclePhoto;
  final List<String>? languages; // Languages guider speaks
  final double? rating;
  final int? totalTrips;
  final String? bio;
  final String? vehicleType;
  final bool? isAvailable;

  UserModel({
    required this.uid,
    required this.name,
    this.email,
    this.phoneNumber,
    this.photoUrl,
    this.language = 'en',
    this.isGuider = false,
    this.isApproved = false,
    required this.createdAt,
    required this.updatedAt,
    this.nicPhoto,
    this.licensePhoto,
    this.vehiclePhoto,
    this.languages,
    this.rating,
    this.totalTrips,
    this.bio,
    this.vehicleType,
    this.isAvailable,
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      name: data['name'] ?? '',
      email: data['email'],
      phoneNumber: data['phoneNumber'],
      photoUrl: data['photoUrl'],
      language: data['language'] ?? 'en',
      isGuider: data['isGuider'] ?? false,
      isApproved: data['isApproved'] ?? false,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      nicPhoto: data['nicPhoto'],
      licensePhoto: data['licensePhoto'],
      vehiclePhoto: data['vehiclePhoto'],
      languages: data['languages'] != null ? List<String>.from(data['languages']) : null,
      rating: data['rating']?.toDouble(),
      totalTrips: data['totalTrips'],
      bio: data['bio'],
      vehicleType: data['vehicleType'],
      isAvailable: data['isAvailable'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'photoUrl': photoUrl,
      'language': language,
      'isGuider': isGuider,
      'isApproved': isApproved,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      if (nicPhoto != null) 'nicPhoto': nicPhoto,
      if (licensePhoto != null) 'licensePhoto': licensePhoto,
      if (vehiclePhoto != null) 'vehiclePhoto': vehiclePhoto,
      if (languages != null) 'languages': languages,
      if (rating != null) 'rating': rating,
      if (totalTrips != null) 'totalTrips': totalTrips,
      if (bio != null) 'bio': bio,
      if (vehicleType != null) 'vehicleType': vehicleType,
      if (isAvailable != null) 'isAvailable': isAvailable,
    };
  }

  UserModel copyWith({
    String? name,
    String? email,
    String? phoneNumber,
    String? photoUrl,
    String? language,
    bool? isGuider,
    bool? isApproved,
    DateTime? updatedAt,
    String? nicPhoto,
    String? licensePhoto,
    String? vehiclePhoto,
    List<String>? languages,
    double? rating,
    int? totalTrips,
    String? bio,
    String? vehicleType,
    bool? isAvailable,
  }) {
    return UserModel(
      uid: uid,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      photoUrl: photoUrl ?? this.photoUrl,
      language: language ?? this.language,
      isGuider: isGuider ?? this.isGuider,
      isApproved: isApproved ?? this.isApproved,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      nicPhoto: nicPhoto ?? this.nicPhoto,
      licensePhoto: licensePhoto ?? this.licensePhoto,
      vehiclePhoto: vehiclePhoto ?? this.vehiclePhoto,
      languages: languages ?? this.languages,
      rating: rating ?? this.rating,
      totalTrips: totalTrips ?? this.totalTrips,
      bio: bio ?? this.bio,
      vehicleType: vehicleType ?? this.vehicleType,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }
}
