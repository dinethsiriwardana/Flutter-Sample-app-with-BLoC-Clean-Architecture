import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../entities/sample_entity.dart';
import '../repositories/sample_repository.dart';

/// Create Sample Use Case - Business logic for creating new samples
///
/// This use case encapsulates the business logic for creating a sample.
/// It implements the UseCase interface from core layer, following Clean Architecture.
///
/// Dependencies:
/// - SampleRepository: Injected via constructor for data access
/// - Imported from core/usecase for base UseCase interface
/// - Uses dartz Either for functional error handling
class SampleCreateUseCase implements UseCase<SampleEntity, SampleCreateParams> {
  /// Repository dependency injected via constructor
  /// This follows Dependency Inversion Principle - use case depends on abstraction, not concrete implementation
  final SampleRepository repository;

  /// Constructor injection - repository will be provided by GetIt service locator
  /// GetIt is configured in injection.dart to provide SampleRepository implementation
  SampleCreateUseCase(this.repository);

  /// Execute the use case
  ///
  /// This method is called by BLoC when user wants to create a sample
  /// Flow: UI -> BLoC -> UseCase -> Repository -> DataSource -> API
  @override
  Future<Either<Failure, SampleEntity>> call(SampleCreateParams params) async {
    // Delegate to repository - use case doesn't handle implementation details
    return await repository.createSample(
      title: params.title,
      description: params.description,
      authToken: params.authToken,
    );
  }
}

/// Parameters for creating a sample
///
/// This class encapsulates all data needed to create a sample.
/// Using a parameter class makes the use case call more explicit and type-safe.
class SampleCreateParams {
  /// Sample title provided by user
  final String title;

  /// Sample description provided by user
  final String description;

  /// Authentication token from logged-in user
  /// This is obtained from local storage or auth state and passed through BLoC
  final String authToken;

  SampleCreateParams({
    required this.title,
    required this.description,
    required this.authToken,
  });
}
