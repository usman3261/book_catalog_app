// lib/providers/auth_provider.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';

final authService = Provider((ref) => AuthService());

// Expose the current user stream for persistent login state
final authStateProvider = StreamProvider<User?>(
      (ref) => ref.read(authService).authStateChanges,
);

// Expose sign-up/sign-in/sign-out functions
final authProvider = Provider((ref) {
  final auth = ref.read(authService);

  Future<void> signUp(String email, String password) async {
    await auth.signUp(email, password);
  }

  Future<void> signIn(String email, String password) async {
    await auth.signIn(email, password);
  }

  Future<void> signOut() async {
    await auth.signOut();
  }

  // Use a record for cleaner exposure: (signUp, signIn, signOut)
  return (signUp, signIn, signOut);
});