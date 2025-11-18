# DiscoverLK - Setup Guide

## Quick Start (5 Minutes)

### Step 1: Install Dependencies
```powershell
cd "d:\shapil project\mobile app"
flutter pub get
```

### Step 2: Setup Firebase
```powershell
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase
flutterfire configure
```
- Select your Firebase project (or create new)
- Select platforms: Android, iOS
- This creates `firebase_options.dart` automatically

### Step 3: Add API Keys

**Gemini AI Key** (Free - 1,500 requests/day)
1. Visit: https://makersuite.google.com/app/apikey
2. Click "Create API Key"
3. Copy the key
4. Open: `lib/features/ai/data/repositories/ai_repository.dart`
5. Replace `YOUR_GEMINI_API_KEY_HERE` with your key

**Google Maps Key** (Free - $200/month credit)
1. Visit: https://console.cloud.google.com/google/maps-apis
2. Enable "Maps SDK for Android" and "Maps SDK for iOS"
3. Create API key
4. **Android**: Add to `android/app/src/main/AndroidManifest.xml`
   ```xml
   <manifest>
     <application>
       <meta-data
         android:name="com.google.android.geo.API_KEY"
         android:value="YOUR_MAPS_API_KEY"/>
     </application>
   </manifest>
   ```
5. **iOS**: Add to `ios/Runner/AppDelegate.swift`
   ```swift
   import GoogleMaps
   
   @UIApplicationMain
   @objc class AppDelegate: FlutterAppDelegate {
     override func application(
       _ application: UIApplication,
       didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
     ) -> Bool {
       GMSServices.provideAPIKey("YOUR_MAPS_API_KEY")
       GeneratedPluginRegistrant.register(with: self)
       return super.application(application, didFinishLaunchingWithOptions: launchOptions)
     }
   }
   ```

### Step 4: Firebase Configuration

**Enable Authentication**
1. Firebase Console → Authentication → Sign-in method
2. Enable: Google, Phone

**Create Firestore Database**
1. Firebase Console → Firestore Database → Create database
2. Start in **test mode** (we'll add rules later)
3. Location: asia-south1 (Mumbai)

**Setup Storage**
1. Firebase Console → Storage → Get started
2. Start in **test mode**

**Add Firestore Security Rules**
1. Firestore → Rules → Edit
2. Copy from `README.md` Firebase Rules section
3. Publish

### Step 5: Run the App
```powershell
flutter run
```

That's it! Your app is now running! 🎉

---

## Detailed Firebase Setup

### Firebase Collections to Create

Run this script in Firebase Console → Firestore → Start collection:

**1. Create `users` collection**
- Add first document manually with ID: `test_user`
- Fields:
  ```
  name: "Test User"
  email: "test@example.com"
  language: "en"
  isGuider: false
  isApproved: false
  createdAt: (server timestamp)
  updatedAt: (server timestamp)
  ```

**2. Create `places` collection**
- Add first document: `kelani_river`
- Fields:
  ```
  name: "Kelani River"
  district: "Gampaha"
  category: "Rivers"
  location: (GeoPoint) 6.9271, 79.9612
  rating: 4.6
  reviewsCount: 0
  description: "Beautiful river perfect for picnics"
  photos: ["https://example.com/photo1.jpg"]
  address: "Kaduwela Road, Kiribathgoda"
  tags: ["river", "family-friendly"]
  isVerified: true
  createdAt: (server timestamp)
  updatedAt: (server timestamp)
  ```

**3. Create empty collections**
- `reviews`
- `guides`
- `itineraries`
- `dts_packages`
- `chats`

---

## Testing Checklist

### Test Authentication
1. Open app → Should show splash screen
2. Swipe through onboarding
3. Click "Continue with Google"
4. Login with your Google account
5. Enter name and select language
6. Should land on Nearby tab

### Test Nearby Feature
1. Allow location permission when asked
2. Should show loading
3. Should display nearby places (if Firestore has data)
4. Try pull-to-refresh

### Test AI Planner
1. Tap AI Agent tab
2. Type: "2 days Ella trip"
3. Send message
4. Should see "AI is creating..." loading
5. After 3-5 seconds, should see AI response
6. Try another query

### Test Navigation
1. Tap each bottom tab
2. All 6 tabs should work
3. Tap a place card → should navigate to detail screen
4. Back button should work

---

## Common Issues & Fixes

### ❌ "Firebase initialization failed"
```powershell
# Delete existing config and reconfigure
rm lib/firebase_options.dart
flutterfire configure
```

### ❌ "Location permission denied"
**Android**: Add to `android/app/src/main/AndroidManifest.xml`
```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

**iOS**: Add to `ios/Runner/Info.plist`
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>We need your location to show nearby places</string>
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>We need your location to show nearby places</string>
```

### ❌ "Gemini API returns 403"
- Check API key is correct
- Enable "Generative Language API" in Google Cloud Console
- Wait 5 minutes for activation

### ❌ "Google Sign In not working"
**Android**: Add SHA-1 fingerprint to Firebase
```powershell
cd android
./gradlew signingReport
# Copy SHA-1 hash
# Add to Firebase Console → Project Settings → Your apps → SHA certificate fingerprints
```

### ❌ "Maps not showing"
- Check API key is added correctly
- Enable Maps SDK in Google Cloud Console
- Rebuild app after adding key

---

## Populating Sample Data

### Script to Add 10 Sample Places

Create file: `scripts/add_sample_data.dart`

```dart
// Run this once to populate Firestore with sample places
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> addSamplePlaces() async {
  final firestore = FirebaseFirestore.instance;
  
  final places = [
    {
      'name': 'Kelani River',
      'district': 'Gampaha',
      'category': 'Rivers',
      'location': GeoPoint(6.9271, 79.9612),
      'rating': 4.6,
      'description': 'Beautiful river perfect for picnics and swimming',
      'photos': ['https://example.com/kelani.jpg'],
      'tags': ['river', 'family-friendly', 'swimming'],
    },
    {
      'name': 'Sigiriya Rock Fortress',
      'district': 'Matale',
      'category': 'Heritage',
      'location': GeoPoint(7.9570, 80.7603),
      'rating': 4.9,
      'description': 'Ancient rock fortress and UNESCO World Heritage Site',
      'photos': ['https://example.com/sigiriya.jpg'],
      'tags': ['history', 'unesco', 'hiking'],
    },
    // Add more places...
  ];
  
  for (var place in places) {
    await firestore.collection('places').add({
      ...place,
      'reviewsCount': 0,
      'isVerified': true,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}
```

---

## Deployment Preparation

### Android Release Build
```powershell
# Create release build
flutter build appbundle --release

# Output: build/app/outputs/bundle/release/app-release.aab
```

### iOS Release Build
```powershell
# Create release build
flutter build ios --release --no-codesign

# Open Xcode for signing and archiving
open ios/Runner.xcworkspace
```

### App Store Assets Needed
- App Icon: 1024x1024px
- Screenshots:
  - iPhone 6.7": 1290x2796px (2-3 images)
  - iPhone 6.5": 1242x2688px (2-3 images)
  - iPad Pro 12.9": 2048x2732px (2-3 images)
- Privacy Policy URL
- Terms of Service URL

---

## Environment Variables (Optional)

For better security, use environment variables:

Create `.env` file:
```
GEMINI_API_KEY=your_gemini_key_here
MAPS_API_KEY=your_maps_key_here
```

Add to `.gitignore`:
```
.env
```

Install package:
```yaml
dependencies:
  flutter_dotenv: ^5.1.0
```

Load in `main.dart`:
```dart
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env");
  runApp(MyApp());
}
```

---

## Next Steps After Setup

1. ✅ Test all features
2. ✅ Add more sample places to Firestore
3. ✅ Customize colors/branding in `app_theme.dart`
4. ✅ Add app icon using `flutter_launcher_icons`
5. ✅ Setup Firebase Crashlytics for error tracking
6. ✅ Add more AI prompt examples
7. ✅ Implement remaining screens (Search, Explore, Profile)
8. ✅ Test on real Android/iOS devices
9. ✅ Deploy to TestFlight (iOS) or Internal Testing (Android)
10. ✅ Launch! 🚀

---

## Support

For issues, check:
1. README.md - Main documentation
2. Firebase Console Logs
3. Flutter Doctor: `flutter doctor -v`
4. Clean build: `flutter clean && flutter pub get`

**Your app is ready to launch! Good luck brother! 🇱🇰❤️**
