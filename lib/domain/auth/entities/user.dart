import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String uid;
  final String? email;
  final String? displayName;
  final String? photoURL;
  final bool emailVerified;
  final String? phoneNumber;
  final DateTime? creationTime;
  final DateTime? lastSignInTime;

  const UserEntity({
    required this.uid,
    this.email,
    this.displayName,
    this.photoURL,
    required this.emailVerified,
    this.phoneNumber,
    this.creationTime,
    this.lastSignInTime,
  });

  // Legacy properties for backward compatibility
  String get id => uid;
  String get name => displayName ?? email?.split('@').first ?? 'User';
  String? get profilePicture => photoURL;

  @override
  List<Object?> get props => [
    uid,
    email,
    displayName,
    photoURL,
    emailVerified,
    phoneNumber,
    creationTime,
    lastSignInTime,
  ];
}
