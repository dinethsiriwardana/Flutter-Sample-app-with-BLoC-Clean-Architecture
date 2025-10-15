import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';
import 'package:equatable/equatable.dart';

class SignUpWithEmailAndPasswordParams extends Equatable {
  final String email;
  final String password;

  const SignUpWithEmailAndPasswordParams({
    required this.email,
    required this.password,
  });

  @override
  List<Object> get props => [email, password];
}

class SignUpWithEmailAndPasswordUseCase
    implements UseCase<UserEntity, SignUpWithEmailAndPasswordParams> {
  final AuthRepository repository;

  SignUpWithEmailAndPasswordUseCase(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(
    SignUpWithEmailAndPasswordParams params,
  ) async {
    return repository.signUpWithEmailAndPassword(
      email: params.email,
      password: params.password,
    );
  }
}
