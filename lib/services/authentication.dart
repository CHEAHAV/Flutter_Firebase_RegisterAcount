import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Authentication {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  static bool _isInitialized = false;

  Future<void> initialize() async {
    if (!_isInitialized) {
      await GoogleSignIn.instance.initialize();
      _isInitialized = true;
    }
  }

  Future<User?> signInWithGoogle() async {
    await initialize(); // Ensure initialized before sign-in

    try {
      if (GoogleSignIn.instance.supportsAuthenticate()) {
        final account = await GoogleSignIn.instance.authenticate(
          scopeHint: ['email'], // Add 'profile' if needed
        );

        final auth = account.authentication;
        if (auth.idToken != null) {
          final userCredential = await _firebaseAuth.signInWithCredential(
            GoogleAuthProvider.credential(
              idToken:
                  auth.idToken, // accessToken omitted (optional in Firebase)
            ),
          );
          return userCredential.user;
        } else {
          throw Exception('No ID token received');
        }
      }
      return null;
    } catch (e) {
      (e);
    }
    return null;
  }

  Future<void> signOut() async {
    try {
      await GoogleSignIn.instance.signOut();
      await _firebaseAuth.signOut();
    } on GoogleSignInException catch (e) {
      (e);
    }
  }
}
