# ✅ DISCOVERLK DEVELOPMENT CHECKLIST

Use this checklist to track your progress from setup to launch!

---

## 🔧 SETUP PHASE

### Flutter Environment
- [ ] Flutter SDK installed (version 3.2.0+)
- [ ] Android Studio / VS Code installed
- [ ] Flutter Doctor shows no errors: `flutter doctor`
- [ ] Android/iOS device connected or emulator running

### Project Dependencies
- [ ] Ran `flutter pub get` successfully
- [ ] No dependency conflicts
- [ ] All packages downloaded

---

## 🔥 FIREBASE CONFIGURATION

### Firebase Project Setup
- [ ] Created Firebase project at console.firebase.google.com
- [ ] Project name: "DiscoverLK"
- [ ] Enabled Google Analytics (optional)

### Android Configuration
- [ ] Added Android app in Firebase Console
- [ ] Package name: `com.discoverlk.app`
- [ ] Downloaded `google-services.json`
- [ ] Placed in: `android/app/google-services.json`
- [ ] Added Firebase Gradle plugins to `android/build.gradle`

### iOS Configuration (if building for iOS)
- [ ] Added iOS app in Firebase Console
- [ ] Bundle ID: `com.discoverlk.app`
- [ ] Downloaded `GoogleService-Info.plist`
- [ ] Placed in: `ios/Runner/GoogleService-Info.plist`

### Firebase Services
- [ ] **Authentication** enabled
  - [ ] Google Sign-In enabled
  - [ ] Phone Authentication enabled
  - [ ] Apple Sign-In enabled (iOS only)
- [ ] **Firestore Database** created (Test mode for now)
- [ ] **Storage** enabled
- [ ] **Cloud Messaging** configured
- [ ] **Analytics** enabled (optional)
- [ ] **Crashlytics** enabled (optional)

### Firebase Options Update
- [ ] Updated `lib/firebase_options.dart` with actual values
- [ ] API keys correct for Android
- [ ] API keys correct for iOS
- [ ] Project ID matches Firebase Console

---

## 🗺️ GOOGLE MAPS SETUP

### Google Cloud Console
- [ ] Opened https://console.cloud.google.com
- [ ] Selected Firebase project
- [ ] Enabled required APIs:
  - [ ] Maps SDK for Android
  - [ ] Maps SDK for iOS
  - [ ] Places API
  - [ ] Geolocation API

### API Key
- [ ] Created API key in "Credentials"
- [ ] Copied API key
- [ ] Added to `android/app/src/main/AndroidManifest.xml`
- [ ] Added to `ios/Runner/AppDelegate.swift` (if iOS)
- [ ] Added to `.env` file

---

## 🤖 AI INTEGRATION

### Gemini AI
- [ ] Visited https://makersuite.google.com/app/apikey
- [ ] Created free API key (1,500 requests/day)
- [ ] Copied API key
- [ ] Updated `lib/core/services/ai_service.dart`
- [ ] Added to `.env` file
- [ ] Tested AI response

---

## 🔐 ENVIRONMENT VARIABLES

### .env File
- [ ] Created `.env` in root directory
- [ ] Added `GEMINI_API_KEY`
- [ ] Added `GOOGLE_MAPS_API_KEY`
- [ ] Added `PAYHERE_MERCHANT_ID` (for payment later)
- [ ] File is in `.gitignore` (security!)

---

## 📊 FIRESTORE DATA STRUCTURE

### Collections Created
- [ ] `users` collection
- [ ] `places` collection
- [ ] `reviews` collection
- [ ] `guides` collection
- [ ] `dts_packages` collection
- [ ] `chats` collection
- [ ] `messages` collection
- [ ] `itineraries` collection

### Sample Data Added
- [ ] Added 5-10 sample places for testing
- [ ] Added 2-3 sample reviews
- [ ] Added 1-2 sample guides
- [ ] Verified data structure matches models

---

## 📱 APP FEATURES TESTING

### Authentication Flow
- [ ] Splash screen displays correctly
- [ ] Onboarding slides work (swipe + skip)
- [ ] Location permission request works
- [ ] Google Sign-In works
- [ ] Phone login + OTP works (if configured)
- [ ] Profile setup saves data
- [ ] User appears in Firestore `users` collection

### Main Navigation
- [ ] All 6 bottom tabs visible
- [ ] Tab switching works smoothly
- [ ] Icons display correctly
- [ ] Active tab highlighted in purple

### Nearby Screen
- [ ] GPS location detected
- [ ] Shows nearby places (real or sample data)
- [ ] Distance calculations correct
- [ ] Place cards display nicely
- [ ] "Get Directions" button works
- [ ] "View Details" button works
- [ ] Filter dialog works
- [ ] Pull to refresh works

### Search Screen
- [ ] Search input works
- [ ] Voice search button visible
- [ ] Results display correctly
- [ ] Filter by category works
- [ ] Search history saved (optional)

### Explore Screen
- [ ] 25 districts displayed in grid
- [ ] Category filters work
- [ ] Tap district → shows places
- [ ] Beautiful card layout
- [ ] Images load properly

### Guides Screen
- [ ] Guide list displays
- [ ] Filter by language works
- [ ] Filter by vehicle type works
- [ ] Rating filter works
- [ ] Green dot for available guides
- [ ] Tap guide → detail page
- [ ] NIC/license photos display
- [ ] "Message Now" button works

### AI Chat Screen
- [ ] Chat interface loads
- [ ] Welcome message displays
- [ ] Can type messages
- [ ] AI responds within 3-5 seconds
- [ ] Response formatted beautifully
- [ ] Uses real review data
- [ ] Budget breakdown shows
- [ ] Day-by-day itinerary clear
- [ ] "Save" button works
- [ ] "Share" button works
- [ ] Clear chat works

### Profile Screen
- [ ] User info displays
- [ ] Profile photo shows
- [ ] Language selection works
- [ ] "Become a Guider" button visible
- [ ] Saved places list works
- [ ] My reviews list works
- [ ] Logout works
- [ ] Delete account works (careful!)

---

## 🎨 UI/UX POLISH

### Design Consistency
- [ ] Purple theme (#6B2D9C) used throughout
- [ ] Google Fonts (Poppins) loads properly
- [ ] Icons consistent
- [ ] Button styles match
- [ ] Card shadows look good
- [ ] Loading indicators work
- [ ] Error messages display nicely

### Responsiveness
- [ ] Works on small phones (iPhone SE)
- [ ] Works on large phones (iPhone Pro Max)
- [ ] Works on tablets
- [ ] No text overflow issues
- [ ] Images scale properly
- [ ] Bottom navigation not overlapping content

### Animations
- [ ] Splash screen animation smooth
- [ ] Page transitions smooth
- [ ] Button press feedback
- [ ] Loading spinners
- [ ] Chat messages animate in

---

## 🚀 PERFORMANCE

### App Performance
- [ ] App opens in <3 seconds
- [ ] No lag when scrolling
- [ ] Images load with shimmer effect
- [ ] Firestore queries optimized
- [ ] No memory leaks
- [ ] Battery usage reasonable

### Offline Support
- [ ] Cached images work offline
- [ ] Error messages when no internet
- [ ] Data persists locally
- [ ] Smooth reconnection

---

## 🔒 SECURITY

### Firebase Rules (IMPORTANT!)
- [ ] Changed Firestore rules from test mode to production
- [ ] Users can only edit their own data
- [ ] Guides require approval
- [ ] Admin functions protected
- [ ] Storage rules set (users can't delete others' photos)

### API Keys
- [ ] `.env` file not committed to Git
- [ ] API keys restricted (not open to public)
- [ ] Google Maps API restricted to app
- [ ] Gemini API key restricted

---

## 📲 BUILD & RELEASE

### Android
- [ ] Built debug APK: `flutter build apk --debug`
- [ ] Tested on real device
- [ ] Built release APK: `flutter build apk --release`
- [ ] Tested release APK
- [ ] Built App Bundle: `flutter build appbundle`
- [ ] Created keystore for signing
- [ ] Updated version in `pubspec.yaml`

### iOS (if applicable)
- [ ] Opened in Xcode
- [ ] Set up provisioning profile
- [ ] Built archive
- [ ] Tested on real iPhone
- [ ] Prepared for App Store

### Play Store Preparation
- [ ] Created developer account ($25 one-time)
- [ ] Prepared app screenshots (8 required)
- [ ] Written app description
- [ ] Prepared privacy policy
- [ ] Set up content rating
- [ ] Uploaded App Bundle

### App Store Preparation (iOS)
- [ ] Created Apple Developer account ($99/year)
- [ ] Prepared screenshots for all device sizes
- [ ] Written app description
- [ ] Prepared privacy policy
- [ ] Set up in-app purchases (if needed)
- [ ] Submitted for review

---

## 🎯 LAUNCH DAY

### Pre-Launch
- [ ] Final testing on multiple devices
- [ ] All team members have access
- [ ] Support email set up
- [ ] Social media ready
- [ ] Website/landing page ready
- [ ] Firebase billing enabled (if needed)

### Launch
- [ ] Submitted to Play Store
- [ ] Submitted to App Store
- [ ] Announced on social media
- [ ] Sent to beta testers
- [ ] Monitoring Firebase Analytics
- [ ] Watching for crashes in Crashlytics

### Post-Launch
- [ ] Responding to user reviews
- [ ] Fixing reported bugs
- [ ] Monitoring server costs
- [ ] Collecting user feedback
- [ ] Planning next features

---

## 📈 GROWTH PHASE

### Marketing
- [ ] SEO for website
- [ ] Social media campaigns
- [ ] Google Ads (optional)
- [ ] Facebook Ads (optional)
- [ ] Partnership with tourism boards
- [ ] Influencer collaborations

### Revenue
- [ ] Guide commissions flowing
- [ ] Payment gateway working (PayHere)
- [ ] Analytics tracking conversions
- [ ] Monthly revenue reports

### Features (Phase 2)
- [ ] Real-time chat fully implemented
- [ ] Payment integration complete
- [ ] Booking calendar system
- [ ] Admin dashboard
- [ ] Push notifications for bookings
- [ ] Multiple languages fully translated
- [ ] Voice input for AI
- [ ] AR features (future)

---

## 🎉 SUCCESS METRICS

Track these monthly:
- [ ] Number of downloads
- [ ] Active users (DAU/MAU)
- [ ] Number of guide bookings
- [ ] Revenue from commissions
- [ ] Average rating in stores
- [ ] User retention rate
- [ ] AI trip plans generated
- [ ] Places reviewed

---

## 📞 SUPPORT & MAINTENANCE

### Regular Tasks
- [ ] Check Firebase usage daily
- [ ] Review Crashlytics weekly
- [ ] Update dependencies monthly
- [ ] Backup Firestore data weekly
- [ ] Monitor API costs
- [ ] Respond to user feedback
- [ ] Plan feature updates

---

## ✅ FINAL CHECK BEFORE LAUNCH

- [ ] All features tested
- [ ] No critical bugs
- [ ] Firebase rules secure
- [ ] API keys protected
- [ ] Privacy policy published
- [ ] Terms of service published
- [ ] Support email working
- [ ] App icon looks great
- [ ] Screenshots look professional
- [ ] Description is compelling
- [ ] Version number set correctly
- [ ] Release notes written

---

🎉 **READY TO CHANGE SRI LANKAN TOURISM FOREVER!** 🇱🇰

When ALL boxes are checked, you're ready to LAUNCH! 🚀
