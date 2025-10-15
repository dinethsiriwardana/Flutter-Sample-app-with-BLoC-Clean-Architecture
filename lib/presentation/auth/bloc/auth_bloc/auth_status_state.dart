part of 'auth_status_bloc.dart';

abstract class AuthStatusState extends Equatable {
  const AuthStatusState();

  @override
  List<Object> get props => [];
}

class AuthStatusInitial extends AuthStatusState {
  const AuthStatusInitial();
}

class AuthStatusLoading extends AuthStatusState {
  const AuthStatusLoading();
}

class AuthStatusAuthenticated extends AuthStatusState {
  const AuthStatusAuthenticated();
}

class AuthStatusUnauthenticated extends AuthStatusState {
  const AuthStatusUnauthenticated();
}
