import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../domain/auth/usecases/is_logged_in_usecase.dart';
import '../../../../core/usecase/usecase.dart';

part 'auth_status_event.dart';
part 'auth_status_state.dart';

class AuthStatusBloc extends Bloc<AuthStatusEvent, AuthStatusState> {
  final IsLoggedInUseCase isLoggedInUseCase;

  AuthStatusBloc({required this.isLoggedInUseCase})
    : super(const AuthStatusInitial()) {
    on<CheckAuthStatus>(_onCheckAuthStatus);
  }

  Future<void> _onCheckAuthStatus(
    CheckAuthStatus event,
    Emitter<AuthStatusState> emit,
  ) async {
    emit(const AuthStatusLoading());

    final result = await isLoggedInUseCase(NoParams());

    result.fold(
      (failure) => emit(const AuthStatusUnauthenticated()),
      (isLoggedIn) => isLoggedIn
          ? emit(const AuthStatusAuthenticated())
          : emit(const AuthStatusUnauthenticated()),
    );
  }
}
