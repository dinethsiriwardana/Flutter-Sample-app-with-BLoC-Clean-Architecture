import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  /// Sign in with email and password
  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  /// Sign up with email and password
  Future<Either<Failure, UserEntity>> signUpWithEmailAndPassword({
    required String email,
    required String password,
  });

  /// Sign in with Google
  Future<Either<Failure, UserEntity>> signInWithGoogle();

  /// Sign in with Apple
  Future<Either<Failure, UserEntity>> signInWithApple();

  /// Sign in with phone number (send OTP)
  Future<Either<Failure, String>> signInWithPhone({
    required String phoneNumber,
  });

  /// Verify phone OTP
  Future<Either<Failure, UserEntity>> verifyPhoneOTP({
    required String verificationId,
    required String smsCode,
  });

  /// Sign out
  Future<Either<Failure, void>> signOut();

  /// Get current user
  Future<Either<Failure, UserEntity?>> getCurrentUser();

  /// Send password reset email
  Future<Either<Failure, void>> sendPasswordResetEmail({required String email});

  /// Send email verification
  Future<Either<Failure, void>> sendEmailVerification();

  /// Check if user is signed in
  Future<Either<Failure, bool>> isSignedIn();

  /// Listen to auth state changes
  Stream<UserEntity?> get authStateChanges;

  // Legacy methods for backward compatibility
  Future<Either<Failure, UserEntity>> login(String email, String password) =>
      signInWithEmailAndPassword(email: email, password: password);

  Future<Either<Failure, UserEntity>> register(String email, String password) =>
      signUpWithEmailAndPassword(email: email, password: password);

  Future<Either<Failure, void>> logout() => signOut();

  Future<Either<Failure, bool>> isLoggedIn() => isSignedIn();
}
