import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/models/place_model.dart';

final placesRepositoryProvider = Provider<PlacesRepository>((ref) {
  return PlacesRepository(firestore: FirebaseFirestore.instance);
});

class PlacesRepository {
  final FirebaseFirestore _firestore;

  PlacesRepository({required FirebaseFirestore firestore})
      : _firestore = firestore;

  // Get nearby places
  Future<List<PlaceModel>> getNearbyPlaces({
    required double latitude,
    required double longitude,
    double radiusInKm = 50.0,
  }) async {
    try {
      // Simple implementation - fetch all places and filter by distance
      // For production, use geoflutterfire for efficient geo queries
      final snapshot = await _firestore
          .collection('places')
          .limit(100)
          .get();

      final places = snapshot.docs
          .map((doc) => PlaceModel.fromFirestore(doc))
          .toList();

      // Filter by distance
      final nearbyPlaces = places.where((place) {
        final distance = place.distanceFrom(latitude, longitude);
        return distance <= radiusInKm;
      }).toList();

      // Sort by distance
      nearbyPlaces.sort((a, b) {
        final distA = a.distanceFrom(latitude, longitude);
        final distB = b.distanceFrom(latitude, longitude);
        return distA.compareTo(distB);
      });

      return nearbyPlaces;
    } catch (e) {
      throw Exception('Failed to load nearby places: $e');
    }
  }

  // Get place by ID
  Future<PlaceModel> getPlaceById(String id) async {
    try {
      final doc = await _firestore.collection('places').doc(id).get();
      if (!doc.exists) {
        throw Exception('Place not found');
      }
      return PlaceModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to load place: $e');
    }
  }

  // Search places
  Future<List<PlaceModel>> searchPlaces(String query) async {
    try {
      final snapshot = await _firestore
          .collection('places')
          .where('name', isGreaterThanOrEqualTo: query)
          .where('name', isLessThan: query + 'z')
          .limit(20)
          .get();

      return snapshot.docs
          .map((doc) => PlaceModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to search places: $e');
    }
  }

  // Get places by district
  Future<List<PlaceModel>> getPlacesByDistrict(String district) async {
    try {
      final snapshot = await _firestore
          .collection('places')
          .where('district', isEqualTo: district)
          .get();

      return snapshot.docs
          .map((doc) => PlaceModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to load places by district: $e');
    }
  }

  // Get places by category
  Future<List<PlaceModel>> getPlacesByCategory(String category) async {
    try {
      final snapshot = await _firestore
          .collection('places')
          .where('category', isEqualTo: category)
          .get();

      return snapshot.docs
          .map((doc) => PlaceModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to load places by category: $e');
    }
  }
}
