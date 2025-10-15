import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';
import 'package:equatable/equatable.dart';

class SignInWithEmailAndPasswordParams extends Equatable {
  final String email;
  final String password;

  const SignInWithEmailAndPasswordParams({
    required this.email,
    required this.password,
  });

  @override
  List<Object> get props => [email, password];
}

class SignInWithEmailAndPasswordUseCase
    implements UseCase<UserEntity, SignInWithEmailAndPasswordParams> {
  final AuthRepository repository;

  SignInWithEmailAndPasswordUseCase(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(
    SignInWithEmailAndPasswordParams params,
  ) async {
    return repository.signInWithEmailAndPassword(
      email: params.email,
      password: params.password,
    );
  }
}
