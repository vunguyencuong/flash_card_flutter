

import 'package:firebase_auth/firebase_auth.dart';

class AuthService{
  final FirebaseAuth _auth;
  AuthService(this._auth);

  Future<UserCredential> signUp({required String email, required String password}){
    return _auth.createUserWithEmailAndPassword(email: email, password: password);
  }

  Future<UserCredential> logIn({required String email, required String password}){
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> signOut() => _auth.signOut();

  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();

}