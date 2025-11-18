import 'package:cloud_firestore/cloud_firestore.dart';

class ItineraryModel {
  final String id;
  final String userId;
  final String title;
  final String description;
  final int duration; // days
  final double budget;
  final List<DayPlan> days;
  final List<String> placeIds;
  final DateTime createdAt;
  final bool isSaved;

  ItineraryModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.duration,
    required this.budget,
    required this.days,
    this.placeIds = const [],
    required this.createdAt,
    this.isSaved = false,
  });

  factory ItineraryModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ItineraryModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      duration: data['duration'] ?? 0,
      budget: (data['budget'] ?? 0).toDouble(),
      days: (data['days'] as List<dynamic>?)
              ?.map((day) => DayPlan.fromJson(day as Map<String, dynamic>))
              .toList() ??
          [],
      placeIds: data['placeIds'] != null ? List<String>.from(data['placeIds']) : [],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      isSaved: data['isSaved'] ?? false,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'title': title,
      'description': description,
      'duration': duration,
      'budget': budget,
      'days': days.map((day) => day.toJson()).toList(),
      'placeIds': placeIds,
      'createdAt': Timestamp.fromDate(createdAt),
      'isSaved': isSaved,
    };
  }
}

class DayPlan {
  final int dayNumber;
  final String title;
  final List<Activity> activities;

  DayPlan({
    required this.dayNumber,
    required this.title,
    required this.activities,
  });

  factory DayPlan.fromJson(Map<String, dynamic> json) {
    return DayPlan(
      dayNumber: json['dayNumber'] ?? 0,
      title: json['title'] ?? '',
      activities: (json['activities'] as List<dynamic>?)
              ?.map((activity) => Activity.fromJson(activity as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dayNumber': dayNumber,
      'title': title,
      'activities': activities.map((activity) => activity.toJson()).toList(),
    };
  }
}

class Activity {
  final String time;
  final String title;
  final String description;
  final String? placeId;

  Activity({
    required this.time,
    required this.title,
    required this.description,
    this.placeId,
  });

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      time: json['time'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      placeId: json['placeId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'time': time,
      'title': title,
      'description': description,
      if (placeId != null) 'placeId': placeId,
    };
  }
}
