import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../repositories/sample_repository.dart';

/// Delete Sample Use Case - Business logic for deleting samples
///
/// This use case handles the business logic for permanently removing a sample.
/// It ensures proper authorization and handles the deletion process.
///
/// Key principles followed:
/// - Single Responsibility: Only handles sample deletion logic
/// - Dependency Inversion: Depends on SampleRepository abstraction
/// - Clean Architecture: Independent of frameworks and external concerns
class SampleDeleteUseCase implements UseCase<void, SampleDeleteParams> {
  /// Repository dependency for data operations
  ///
  /// Injected via constructor - this is provided by GetIt service locator
  /// which is configured in injection.dart. The repository handles all
  /// data access logic including API calls and local storage.
  final SampleRepository repository;

  /// Constructor injection
  ///
  /// GetIt will automatically provide the SampleRepository implementation
  /// when this use case is requested. This enables:
  /// - Testability: Can inject mock repositories for unit testing
  /// - Flexibility: Can change repository implementation without affecting use case
  /// - Loose coupling: Use case doesn't know about specific data sources
  SampleDeleteUseCase(this.repository);

  /// Execute the deletion operation
  ///
  /// Called by SampleBloc when user confirms sample deletion.
  ///
  /// Process flow:
  /// 1. User taps delete button in UI
  /// 2. UI shows confirmation dialog
  /// 3. User confirms deletion
  /// 4. UI triggers BLoC event
  /// 5. BLoC calls this use case
  /// 6. Use case delegates to repository
  /// 7. Repository calls remote data source
  /// 8. Remote data source makes DELETE API call with auth token
  /// 9. Success/failure result flows back through layers
  ///
  /// Returns Either<Failure, void>:
  /// - Left (Failure): Network error, unauthorized, sample not found, etc.
  /// - Right (void): Successfully deleted - no data returned
  @override
  Future<Either<Failure, void>> call(SampleDeleteParams params) async {
    // Add any business validation here if needed
    // For example: check if user has permission to delete this sample

    // Delegate to repository for actual deletion
    return await repository.deleteSample(
      sampleId: params.sampleId,
      authToken: params.authToken,
    );
  }
}

/// Parameters for deleting a sample
///
/// Encapsulates the data needed to delete a sample.
/// Follows the same pattern as other use case parameter classes
/// for consistency and type safety.
class SampleDeleteParams {
  /// ID of the sample to delete
  final String sampleId;

  /// Authentication token for authorization
  ///
  /// Critical for security:
  /// - Identifies the current user
  /// - Authorizes the delete operation
  /// - Server validates user owns this sample before deletion
  /// - Prevents unauthorized deletions
  ///
  /// This token is:
  /// - Stored in local storage (SharedPreferences)
  /// - Retrieved by AuthLocalDataSource
  /// - Passed through BLoC to this use case
  /// - Included in API request headers
  final String authToken;

  SampleDeleteParams({required this.sampleId, required this.authToken});
}
