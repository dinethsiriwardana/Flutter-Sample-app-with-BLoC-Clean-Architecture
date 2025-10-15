import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../entities/sample_entity.dart';
import '../repositories/sample_repository.dart';

/// Update Sample Use Case - Business logic for updating existing samples
///
/// This use case encapsulates the business rules for updating sample data.
/// It ensures that only authenticated users can update their own samples.
///
/// Clean Architecture benefits:
/// - Business logic is isolated from UI and data access concerns
/// - Easy to test without dependencies on external systems
/// - Can be reused across different UI implementations
class SampleUpdateUseCase implements UseCase<SampleEntity, SampleUpdateParams> {
  /// Repository dependency for data operations
  ///
  /// This dependency is injected through constructor, following
  /// Dependency Inversion Principle. The use case depends on the
  /// SampleRepository abstraction, not a concrete implementation.
  final SampleRepository repository;

  /// Constructor injection
  ///
  /// GetIt service locator will inject the repository implementation
  /// when creating this use case instance. This is configured in
  /// injection.dart where we register all dependencies.
  SampleUpdateUseCase(this.repository);

  /// Execute the update operation
  ///
  /// This method is called by the BLoC when user submits sample updates.
  ///
  /// Flow:
  /// 1. User edits sample in UI and submits
  /// 2. UI triggers BLoC event with updated data
  /// 3. BLoC calls this use case with parameters
  /// 4. Use case validates business rules (if any)
  /// 5. Use case delegates to repository for data persistence
  /// 6. Repository calls remote data source to update via API
  /// 7. Updated sample data flows back through the layers
  ///
  /// Returns Either<Failure, SampleEntity>:
  /// - Left (Failure): Validation error, network error, unauthorized, etc.
  /// - Right (SampleEntity): Successfully updated sample with new data
  @override
  Future<Either<Failure, SampleEntity>> call(SampleUpdateParams params) async {
    // Add any business validation here if needed
    // For example: validate title length, description content, etc.

    // Delegate to repository for data update
    return await repository.updateSample(
      sampleId: params.sampleId,
      title: params.title,
      description: params.description,
      authToken: params.authToken,
    );
  }
}

/// Parameters for updating a sample
///
/// Contains all data needed to update an existing sample.
/// Using a dedicated params class provides:
/// - Type safety and compile-time validation
/// - Clear documentation of required data
/// - Easy to extend with additional fields
/// - Consistent pattern across all use cases
class SampleUpdateParams {
  /// ID of the sample to update
  final String sampleId;

  /// New title for the sample
  final String title;

  /// New description for the sample
  final String description;

  /// Authentication token for authorization
  ///
  /// Used for:
  /// - API request authentication (HTTP Authorization header)
  /// - Server-side validation that user owns this sample
  /// - Security: prevents users from updating others' samples
  final String authToken;

  SampleUpdateParams({
    required this.sampleId,
    required this.title,
    required this.description,
    required this.authToken,
  });
}
