import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../config/startup_status.dart';

class AuthUnavailableException implements Exception {
  const AuthUnavailableException();

  @override
  String toString() => 'Authentication is not configured on this build.';
}

class AuthService {
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  FirebaseAuth get _auth {
    if (!AppStartupStatus.firebaseReady) throw const AuthUnavailableException();
    return FirebaseAuth.instance;
  }

  Stream<User?> get authStateChanges {
    if (!AppStartupStatus.firebaseReady) return Stream<User?>.value(null);
    try {
      return FirebaseAuth.instance.authStateChanges();
    } catch (_) {
      return Stream<User?>.value(null);
    }
  }

  User? get currentUser {
    if (!AppStartupStatus.firebaseReady) return null;
    try {
      return FirebaseAuth.instance.currentUser;
    } catch (_) {
      return null;
    }
  }

  Future<UserCredential> signUp({required String email, required String password, required String username}) async {
    final cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    await cred.user?.updateDisplayName(username);
    return cred;
  }

  Future<UserCredential> login({required String email, required String password}) {
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> resetPassword(String email) {
    return _auth.sendPasswordResetEmail(email: email);
  }

  Future<UserCredential?> signInWithGoogle() async {
    if (!AppStartupStatus.firebaseReady) throw const AuthUnavailableException();
    final googleUser = await _googleSignIn.signIn();
    if (googleUser == null) return null;
    final googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    return _auth.signInWithCredential(credential);
  }

  Future<String?> getIdToken() async {
    final user = currentUser;
    if (user == null) return null;
    try {
      return user.getIdToken();
    } catch (_) {
      return null;
    }
  }

  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
    } catch (_) {
      // Sign-out should still continue for Firebase if Google sign-out is unavailable.
    }
    if (AppStartupStatus.firebaseReady) {
      await _auth.signOut();
    }
  }
}
