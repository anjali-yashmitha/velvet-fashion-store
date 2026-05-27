import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // 1. Sign Up
  Future<User?> signUpWithEmailPassword(String email, String password, String name) async {
    try {
      UserCredential credential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      // Save the user's name to their profile
      await credential.user?.updateDisplayName(name);
      return credential.user;
    } catch (e) {
      rethrow; // Pass the error to the UI to show a message
    }
  }

  // 2. Login
  Future<User?> signInWithEmailPassword(String email, String password) async {
    try {
      UserCredential credential = await _auth.signInWithEmailAndPassword(email: email, password: password);
      return credential.user;
    } catch (e) {
      rethrow;
    }
  }

  // 3. Logout
  Future<void> signOut() async {
    await _auth.signOut();
  }
}
