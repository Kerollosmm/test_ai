import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../../../../core/error/failures.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> register(String email, String password, String role);
  Future<void> logout();
  Future<UserModel?> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  AuthRemoteDataSourceImpl({required this.firebaseAuth, required this.firestore});

  @override
  Future<UserModel> login(String email, String password) async {
    try {
      final userCredential = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = userCredential.user;
      if (user != null) {
        // Fetch role from Firestore
        final doc = await firestore.collection('users').doc(user.uid).get();
        String role = 'student'; // Default fallback
        if (doc.exists && doc.data() != null) {
          role = doc.data()!['role'] as String? ?? 'student';
        }

        return UserModel(uid: user.uid, email: user.email!, role: role);
      } else {
        throw ServerFailure('Login failed');
      }
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<UserModel> register(String email, String password, String role) async {
     try {
      final userCredential = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = userCredential.user;
      if (user != null) {
        // Save user data with role to Firestore
        await firestore.collection('users').doc(user.uid).set({
          'email': email,
          'role': role,
          'createdAt': FieldValue.serverTimestamp(),
        });

        return UserModel(uid: user.uid, email: user.email!, role: role);
      } else {
        throw ServerFailure('Registration failed');
      }
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> logout() async {
    await firebaseAuth.signOut();
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final user = firebaseAuth.currentUser;
    if (user != null) {
       // Ideally fetch fresh role, but for checking session we might just check auth
       // For completeness, let's try to get the role if possible, or fallback
       try {
         final doc = await firestore.collection('users').doc(user.uid).get();
         final role = doc.data()?['role'] as String? ?? 'student';
         return UserModel(uid: user.uid, email: user.email!, role: role);
       } catch (_) {
         return UserModel(uid: user.uid, email: user.email!, role: 'student');
       }
    }
    return null;
  }
}
