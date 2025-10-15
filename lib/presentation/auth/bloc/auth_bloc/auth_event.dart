part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthStarted extends AuthEvent {}

class AuthSignInRequested extends AuthEvent {
  final String email;
  final String password;

  const AuthSignInRequested({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}

class AuthSignUpRequested extends AuthEvent {
  final String email;
  final String password;

  const AuthSignUpRequested({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}

class AuthSignOutRequested extends AuthEvent {}

class AuthGoogleSignInRequested extends AuthEvent {}

class AuthAppleSignInRequested extends AuthEvent {}

class AuthPhoneSignInRequested extends AuthEvent {
  final String phoneNumber;

  const AuthPhoneSignInRequested({required this.phoneNumber});

  @override
  List<Object> get props => [phoneNumber];
}

class AuthPhoneOTPVerified extends AuthEvent {
  final String verificationId;
  final String smsCode;

  const AuthPhoneOTPVerified({
    required this.verificationId,
    required this.smsCode,
  });

  @override
  List<Object> get props => [verificationId, smsCode];
}

class AuthPasswordResetRequested extends AuthEvent {
  final String email;

  const AuthPasswordResetRequested({required this.email});

  @override
  List<Object> get props => [email];
}

class AuthEmailVerificationRequested extends AuthEvent {}

class AuthUserChanged extends AuthEvent {
  final UserEntity? user;

  const AuthUserChanged({this.user});

  @override
  List<Object?> get props => [user];
}
