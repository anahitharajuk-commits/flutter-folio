import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // 1. SIGN UP: Create a new user
  Future<UserCredential?> signUp(String email, String password) async {
    try {
      return await _auth.createUserWithEmailAndPassword(
        email: email, 
        password: password
      );
    } catch (e) {
      print("Sign Up Error: $e");
      return null;
    }
  }

  // 2. SIGN IN: Log in an existing user
  Future<UserCredential?> signIn(String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email, 
        password: password
      );
    } catch (e) {
      print("Sign In Error: $e");
      return null;
    }
  }

  // 3. SIGN OUT
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // 4. CURRENT USER: A helper to get the user object easily
  User? get currentUser => _auth.currentUser;
}
