import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../entities/sample_entity.dart';

/// Sample Repository Interface - Contract for data access operations
///
/// This abstract class defines the contract that data layer must implement.
/// It follows Clean Architecture principles by defining what operations are needed
/// without specifying how they should be implemented.
///
/// Uses Either<Failure, T> pattern from dartz package for functional error handling
/// - Left side contains Failure (error state)
/// - Right side contains success data
abstract class SampleRepository {
  /// Create a new sample
  ///
  /// Takes sample data and user authentication token
  /// Returns Either<Failure, SampleEntity> - success returns created sample with ID
  ///
  /// Requires authentication token for API authorization
  Future<Either<Failure, SampleEntity>> createSample({
    required String title,
    required String description,
    required String authToken, // User authentication token for API calls
  });

  /// Retrieve all samples for the authenticated user
  ///
  /// Fetches user's samples from remote API using authentication token
  /// Returns Either<Failure, List<SampleEntity>>
  ///
  /// Authentication token is used to:
  /// - Authorize API request
  /// - Filter samples by user ownership
  Future<Either<Failure, List<SampleEntity>>> getSamples({
    required String authToken, // User authentication token for API calls
  });

  /// Retrieve a specific sample by ID
  ///
  /// Fetches single sample details from remote API
  /// Returns Either<Failure, SampleEntity>
  ///
  /// Requires both sample ID and auth token for security
  Future<Either<Failure, SampleEntity>> getSampleById({
    required String sampleId,
    required String authToken, // User authentication token for API calls
  });

  /// Update an existing sample
  ///
  /// Updates sample data on remote server
  /// Returns Either<Failure, SampleEntity> with updated data
  ///
  /// Auth token ensures user can only update their own samples
  Future<Either<Failure, SampleEntity>> updateSample({
    required String sampleId,
    required String title,
    required String description,
    required String authToken, // User authentication token for API calls
  });

  /// Delete a sample
  ///
  /// Removes sample from remote server
  /// Returns Either<Failure, void> - success means deletion completed
  ///
  /// Auth token ensures user can only delete their own samples
  Future<Either<Failure, void>> deleteSample({
    required String sampleId,
    required String authToken, // User authentication token for API calls
  });
}
