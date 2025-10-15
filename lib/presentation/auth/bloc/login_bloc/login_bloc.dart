import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../domain/auth/entities/user.dart';
import '../../../../domain/auth/usecases/login_usecase.dart';
import '../../../../domain/auth/usecases/sign_in_with_google_usecase.dart';
import '../../../../domain/auth/usecases/sign_in_with_apple_usecase.dart';
import '../../../../domain/auth/repositories/auth_repository.dart';
import '../../../../core/usecase/usecase.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase loginUseCase;
  final SignInWithGoogleUseCase signInWithGoogleUseCase;
  final SignInWithAppleUseCase signInWithAppleUseCase;
  final AuthRepository authRepository;

  LoginBloc({
    required this.loginUseCase,
    required this.signInWithGoogleUseCase,
    required this.signInWithAppleUseCase,
    required this.authRepository,
  }) : super(LoginInitial()) {
    on<LoginButtonPressed>(_onLoginButtonPressed);
    on<LoginGooglePressed>(_onLoginGooglePressed);
    on<LoginApplePressed>(_onLoginApplePressed);
    on<LoginPhonePressed>(_onLoginPhonePressed);
    on<LoginPhoneOTPVerified>(_onLoginPhoneOTPVerified);
    on<LoginReset>(_onLoginReset);
  }

  Future<void> _onLoginButtonPressed(
    LoginButtonPressed event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());

    final result = await loginUseCase(
      LoginParams(email: event.email, password: event.password),
    );

    result.fold(
      (failure) => emit(LoginFailure(message: failure.message)),
      (user) => emit(LoginSuccess(user: user)),
    );
  }

  Future<void> _onLoginGooglePressed(
    LoginGooglePressed event,
    Emitter<LoginState> emit,
  ) async {
    final result = await signInWithGoogleUseCase(NoParams());

    result.fold(
      (failure) => emit(LoginFailure(message: failure.message)),
      (user) => emit(LoginSuccess(user: user)),
    );
  }

  Future<void> _onLoginApplePressed(
    LoginApplePressed event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());

    final result = await signInWithAppleUseCase(NoParams());

    result.fold(
      (failure) => emit(LoginFailure(message: failure.message)),
      (user) => emit(LoginSuccess(user: user)),
    );
  }

  Future<void> _onLoginPhonePressed(
    LoginPhonePressed event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());

    final result = await authRepository.signInWithPhone(
      phoneNumber: event.phoneNumber,
    );

    result.fold(
      (failure) => emit(LoginFailure(message: failure.message)),
      (verificationId) => emit(
        LoginPhoneCodeSent(
          verificationId: verificationId,
          phoneNumber: event.phoneNumber,
        ),
      ),
    );
  }

  Future<void> _onLoginPhoneOTPVerified(
    LoginPhoneOTPVerified event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());

    final result = await authRepository.verifyPhoneOTP(
      verificationId: event.verificationId,
      smsCode: event.smsCode,
    );

    result.fold(
      (failure) => emit(LoginFailure(message: failure.message)),
      (user) => emit(LoginSuccess(user: user)),
    );
  }

  void _onLoginReset(LoginReset event, Emitter<LoginState> emit) {
    emit(LoginInitial());
  }
}
