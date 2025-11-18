import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import '../../../../core/models/place_model.dart';
import '../../data/repositories/places_repository.dart';

// User location provider
final userLocationProvider = StreamProvider<Position?>((ref) async* {
  try {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      yield null;
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        yield null;
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      yield null;
      return;
    }

    // Get current position
    Position position = await Geolocator.getCurrentPosition();
    yield position;

    // Stream position updates
    await for (final position in Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 100, // Update every 100 meters
      ),
    )) {
      yield position;
    }
  } catch (e) {
    yield null;
  }
});

// Nearby places provider
final nearbyPlacesProvider =
    StateNotifierProvider<NearbyPlacesNotifier, AsyncValue<List<PlaceModel>>>(
  (ref) => NearbyPlacesNotifier(ref),
);

class NearbyPlacesNotifier extends StateNotifier<AsyncValue<List<PlaceModel>>> {
  final Ref _ref;

  NearbyPlacesNotifier(this._ref) : super(const AsyncValue.loading()) {
    loadNearbyPlaces();
  }

  Future<void> loadNearbyPlaces() async {
    state = const AsyncValue.loading();
    
    try {
      final position = await _ref.read(userLocationProvider.future);
      if (position == null) {
        state = AsyncValue.error('Location not available', StackTrace.current);
        return;
      }

      final repository = _ref.read(placesRepositoryProvider);
      final places = await repository.getNearbyPlaces(
        latitude: position.latitude,
        longitude: position.longitude,
        radiusInKm: 50.0,
      );

      state = AsyncValue.data(places);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}
