import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../entities/sample_entity.dart';
import '../repositories/sample_repository.dart';

/// Get Samples Use Case - Business logic for retrieving user's samples
///
/// This use case handles fetching all samples belonging to the authenticated user.
/// It follows Clean Architecture by keeping business logic separate from UI and data layers.
///
/// Flow: UI requests data -> BLoC calls use case -> Use case calls repository ->
///       Repository calls data source -> Data source calls API -> Response flows back
class SampleGetListUseCase
    implements UseCase<List<SampleEntity>, SampleGetListParams> {
  /// Repository dependency - injected via constructor
  ///
  /// The repository interface is defined in domain layer but implemented in data layer.
  /// This follows Dependency Inversion Principle - high-level modules (use cases)
  /// don't depend on low-level modules (repositories), both depend on abstractions.
  final SampleRepository repository;

  /// Constructor injection
  ///
  /// GetIt service locator (configured in injection.dart) will provide the repository instance
  /// when this use case is requested. This enables:
  /// - Testability: Easy to mock repository for unit tests
  /// - Flexibility: Can swap repository implementations without changing use case
  SampleGetListUseCase(this.repository);

  /// Execute the use case
  ///
  /// Called by SampleBloc when UI needs to load samples list
  /// Returns Either<Failure, List<SampleEntity>>:
  /// - Left (Failure): Network error, auth error, server error, etc.
  /// - Right (List<SampleEntity>): Successfully retrieved samples
  @override
  Future<Either<Failure, List<SampleEntity>>> call(
    SampleGetListParams params,
  ) async {
    // Delegate to repository - use case focuses on business logic, not implementation
    return await repository.getSamples(authToken: params.authToken);
  }
}

/// Parameters for getting samples list
///
/// Encapsulates the data needed to retrieve samples.
/// Currently only needs auth token, but using a params class provides:
/// - Extensibility: Easy to add pagination, filtering, sorting parameters later
/// - Type safety: Compile-time checking of required parameters
/// - Clarity: Makes use case calls more explicit
class SampleGetListParams {
  /// Authentication token from current user session
  ///
  /// This token is:
  /// - Obtained from local storage (SharedPreferences) via AuthLocalDataSource
  /// - Used to authenticate API requests
  /// - Required for server to identify user and return only their samples
  /// - Passed from UI -> BLoC -> UseCase -> Repository -> DataSource -> API Headers
  final String authToken;

  SampleGetListParams({required this.authToken});
}
