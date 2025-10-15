part of 'login_bloc.dart';

abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object> get props => [];
}

class LoginButtonPressed extends LoginEvent {
  final String email;
  final String password;

  const LoginButtonPressed({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}

class LoginGooglePressed extends LoginEvent {
  const LoginGooglePressed();
}

class LoginApplePressed extends LoginEvent {
  const LoginApplePressed();
}

class LoginPhonePressed extends LoginEvent {
  final String phoneNumber;

  const LoginPhonePressed({required this.phoneNumber});

  @override
  List<Object> get props => [phoneNumber];
}

class LoginPhoneOTPVerified extends LoginEvent {
  final String verificationId;
  final String smsCode;

  const LoginPhoneOTPVerified({
    required this.verificationId,
    required this.smsCode,
  });

  @override
  List<Object> get props => [verificationId, smsCode];
}

class LoginReset extends LoginEvent {
  const LoginReset();
}
