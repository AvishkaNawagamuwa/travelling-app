import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewModel {
  final String id;
  final String placeId;
  final String userId;
  final String userName;
  final String? userPhoto;
  final String text;
  final double rating;
  final List<String> photos;
  final String language; // 'en', 'si', 'ta'
  final int helpfulCount;
  final DateTime createdAt;

  ReviewModel({
    required this.id,
    required this.placeId,
    required this.userId,
    required this.userName,
    this.userPhoto,
    required this.text,
    required this.rating,
    this.photos = const [],
    this.language = 'en',
    this.helpfulCount = 0,
    required this.createdAt,
  });

  factory ReviewModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ReviewModel(
      id: doc.id,
      placeId: data['placeId'] ?? '',
      userId: data['userId'] ?? '',
      userName: data['userName'] ?? '',
      userPhoto: data['userPhoto'],
      text: data['text'] ?? '',
      rating: (data['rating'] ?? 0).toDouble(),
      photos: data['photos'] != null ? List<String>.from(data['photos']) : [],
      language: data['language'] ?? 'en',
      helpfulCount: data['helpfulCount'] ?? 0,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'placeId': placeId,
      'userId': userId,
      'userName': userName,
      'userPhoto': userPhoto,
      'text': text,
      'rating': rating,
      'photos': photos,
      'language': language,
      'helpfulCount': helpfulCount,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}
