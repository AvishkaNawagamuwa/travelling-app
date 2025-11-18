import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../../core/models/user_model.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    auth: FirebaseAuth.instance,
    firestore: FirebaseFirestore.instance,
    storage: FirebaseStorage.instance,
  );
});

class AuthRepository {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;

  AuthRepository({
    required FirebaseAuth auth,
    required FirebaseFirestore firestore,
    required FirebaseStorage storage,
  })  : _auth = auth,
        _firestore = firestore,
        _storage = storage;

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Auth state stream
  Stream<User?> authStateChanges() => _auth.authStateChanges();

  // Get user data stream
  Stream<UserModel?> userDataStream(String uid) {
    return _firestore.collection('users').doc(uid).snapshots().map(
          (doc) => doc.exists ? UserModel.fromFirestore(doc) : null,
        );
  }

  // Sign in with Google
  Future<UserCredential> signInWithGoogle() async {
    final GoogleSignIn googleSignIn = GoogleSignIn();
    final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

    if (googleUser == null) {
      throw Exception('Google sign in cancelled');
    }

    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCredential = await _auth.signInWithCredential(credential);
    
    // Create user document if doesn't exist
    await _createUserIfNotExists(userCredential.user!);
    
    return userCredential;
  }

  // Sign in with Apple
  Future<UserCredential> signInWithApple() async {
    final appleProvider = AppleAuthProvider();
    final userCredential = await _auth.signInWithProvider(appleProvider);
    
    // Create user document if doesn't exist
    await _createUserIfNotExists(userCredential.user!);
    
    return userCredential;
  }

  // Create user document if doesn't exist
  Future<void> _createUserIfNotExists(User user) async {
    final userDoc = await _firestore.collection('users').doc(user.uid).get();
    
    if (!userDoc.exists) {
      final now = DateTime.now();
      final userData = UserModel(
        uid: user.uid,
        name: user.displayName ?? '',
        email: user.email,
        phoneNumber: user.phoneNumber,
        photoUrl: user.photoURL,
        createdAt: now,
        updatedAt: now,
      );
      
      await _firestore.collection('users').doc(user.uid).set(userData.toFirestore());
    }
  }

  // Update user profile
  Future<void> updateProfile({
    required String name,
    required String language,
    File? profileImage,
  }) async {
    if (_auth.currentUser == null) {
      throw Exception('No user logged in');
    }

    String? photoUrl;
    if (profileImage != null) {
      photoUrl = await _uploadProfileImage(profileImage);
    }

    await _firestore.collection('users').doc(_auth.currentUser!.uid).update({
      'name': name,
      'language': language,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // Upload profile image
  Future<String> _uploadProfileImage(File image) async {
    final ref = _storage.ref().child('profile_images/${_auth.currentUser!.uid}.jpg');
    await ref.putFile(image);
    return await ref.getDownloadURL();
  }

  // Sign out
  Future<void> signOut() async {
    await GoogleSignIn().signOut();
    await _auth.signOut();
  }
}
