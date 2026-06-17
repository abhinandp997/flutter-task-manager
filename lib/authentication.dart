import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Authentication {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<UserCredential?> siginWithGoogle() async {
    try {
      final GoogleSignInAccount googleUser = await GoogleSignIn.instance
          .authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      print("LOGIN SUCCESS: ${userCredential.user?.email}");
      return userCredential;
    } on FirebaseAuthException catch (e) {
      print('FirebaseAuth error ${e.message}');
      throw Exception(e.message ?? 'Firebase Authentication Error');
    } catch (e) {
      print('FirebaseAuth 2nd catch ${e.toString()}');
      throw Exception('Google Sigin Failed $e');
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    await GoogleSignIn.instance.signOut();
  }
}
