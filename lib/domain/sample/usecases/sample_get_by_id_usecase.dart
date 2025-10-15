import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../entities/sample_entity.dart';
import '../repositories/sample_repository.dart';

/// Get Single Sample Use Case - Business logic for retrieving a specific sample
///
/// This use case handles fetching detailed information for a single sample by ID.
/// Used when user wants to view or edit a specific sample.
///
/// Follows Clean Architecture principles:
/// - Independent of frameworks and UI
/// - Testable business logic
/// - Depends on abstractions (SampleRepository interface)
class SampleGetByIdUseCase
    implements UseCase<SampleEntity, SampleGetByIdParams> {
  /// Repository dependency for data access
  ///
  /// Injected via constructor - this follows Dependency Injection pattern
  /// The actual implementation is provided by GetIt service locator
  /// configured in injection.dart
  final SampleRepository repository;

  /// Constructor injection
  ///
  /// When GetIt creates this use case instance, it will automatically
  /// provide the registered SampleRepository implementation.
  /// This enables:
  /// - Loose coupling between layers
  /// - Easy testing with mock repositories
  /// - Ability to change data sources without affecting business logic
  SampleGetByIdUseCase(this.repository);

  /// Execute the use case
  ///
  /// Flow:
  /// 1. UI requests specific sample details
  /// 2. BLoC calls this use case with sample ID and auth token
  /// 3. Use case delegates to repository
  /// 4. Repository uses data source to make API call
  /// 5. Response flows back through the layers
  ///
  /// Returns Either<Failure, SampleEntity>:
  /// - Left (Failure): Sample not found, unauthorized, network error, etc.
  /// - Right (SampleEntity): Successfully retrieved sample with full details
  @override
  Future<Either<Failure, SampleEntity>> call(SampleGetByIdParams params) async {
    // Delegate to repository layer - use case doesn't handle data access details
    return await repository.getSampleById(
      sampleId: params.sampleId,
      authToken: params.authToken,
    );
  }
}

/// Parameters for getting a specific sample
///
/// Encapsulates all data needed to retrieve a single sample.
/// Using parameter classes provides:
/// - Type safety at compile time
/// - Clear interface for use case calls
/// - Easy to extend with additional parameters if needed
class SampleGetByIdParams {
  /// Unique identifier of the sample to retrieve
  final String sampleId;

  /// Authentication token for API authorization
  ///
  /// This token:
  /// - Identifies the current user
  /// - Authorizes the API request
  /// - Ensures user can only access their own samples (server-side validation)
  /// - Is included in HTTP headers (Authorization: Bearer {token})
  final String authToken;

  SampleGetByIdParams({required this.sampleId, required this.authToken});
}
