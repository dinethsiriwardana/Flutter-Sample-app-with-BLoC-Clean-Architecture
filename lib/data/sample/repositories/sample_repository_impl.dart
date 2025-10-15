import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/network_info.dart';
import '../../../domain/sample/entities/sample_entity.dart';
import '../../../domain/sample/repositories/sample_repository.dart';
import '../datasources/sample_remote_data_source.dart';
import '../datasources/sample_local_data_source.dart';
import '../models/sample_model.dart';

/// Sample Repository Implementation - Data layer implementation of repository contract
///
/// This class implements the SampleRepository interface defined in the domain layer.
/// It coordinates between remote and local data sources to provide a unified data access layer.
///
/// Key responsibilities:
/// - Implement domain layer repository contract
/// - Coordinate between remote API and local cache
/// - Handle network connectivity logic
/// - Convert data models to domain entities
/// - Manage error handling and convert exceptions to failures
///
/// Follows Clean Architecture principles:
/// - Implements domain layer interface
/// - Depends on abstractions (data source interfaces)
/// - Contains no business logic (delegates to use cases)
/// - Handles data access concerns only
class SampleRepositoryImpl implements SampleRepository {
  /// Remote data source for API operations
  ///
  /// Handles all HTTP requests to the sample API endpoints.
  /// Injected via constructor - provided by GetIt service locator
  /// configured in injection.dart.
  final SampleRemoteDataSource remoteDataSource;

  /// Local data source for caching operations
  ///
  /// Manages local storage of sample data using SharedPreferences.
  /// Provides offline access and performance improvements.
  /// Injected via constructor from GetIt service locator.
  final SampleLocalDataSource localDataSource;

  /// Network connectivity checker
  ///
  /// Determines if device has internet connection to decide
  /// whether to fetch from remote API or use local cache.
  /// Injected via constructor from GetIt service locator.
  final NetworkInfo networkInfo;

  /// Constructor injection
  ///
  /// All dependencies are provided by GetIt service locator which is
  /// configured in injection.dart. This enables:
  /// - Easy testing with mock dependencies
  /// - Loose coupling between components
  /// - Consistent dependency management
  SampleRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  /// Create new sample
  ///
  /// Always requires network connection for API call.
  /// After successful creation, caches the result locally.
  ///
  /// Flow:
  /// 1. Check network connectivity
  /// 2. Call remote data source to create sample via API
  /// 3. Convert SampleModel to SampleEntity
  /// 4. Cache the created sample locally
  /// 5. Return success result
  ///
  /// Error handling:
  /// - Network unavailable: Return ConnectionFailure
  /// - API errors: Convert exceptions to appropriate failures
  @override
  Future<Either<Failure, SampleEntity>> createSample({
    required String title,
    required String description,
    required String authToken,
  }) async {
    // Check network connectivity
    if (await networkInfo.isConnected) {
      try {
        // Create sample via API
        final SampleModel sampleModel = await remoteDataSource.createSample(
          title: title,
          description: description,
          authToken: authToken,
        );

        // Cache the created sample
        await localDataSource.cacheSample(sampleModel);

        // Convert to domain entity and return
        return Right(sampleModel.toEntity());
      } on AuthException catch (e) {
        return Left(AuthFailure(e.message));
      } on ValidationException catch (e) {
        return Left(ValidationFailure(e.message));
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } catch (e) {
        return Left(ServerFailure('Unexpected error occurred: $e'));
      }
    } else {
      return const Left(ConnectionFailure('No internet connection'));
    }
  }

  /// Get list of samples
  ///
  /// Implements cache-first strategy with network fallback:
  /// 1. If network available: fetch from API and cache result
  /// 2. If network unavailable: try to load from cache
  /// 3. If no cache available: return connection failure
  ///
  /// This strategy provides:
  /// - Fresh data when network is available
  /// - Offline access to previously loaded data
  /// - Graceful degradation when network is poor
  @override
  Future<Either<Failure, List<SampleEntity>>> getSamples({
    required String authToken,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        // Fetch fresh data from API
        final List<SampleModel> sampleModels = await remoteDataSource
            .getSamples(authToken: authToken);

        // Cache the fetched samples
        await localDataSource.cacheSamples(sampleModels);

        // Convert to domain entities
        final List<SampleEntity> entities = sampleModels
            .map((model) => model.toEntity())
            .toList();

        return Right(entities);
      } on AuthException catch (e) {
        return Left(AuthFailure(e.message));
      } on ServerException catch (e) {
        // If API fails, try to load from cache as fallback
        return _getCachedSamplesAsFallback(e.message);
      } catch (e) {
        // If unexpected error, try cache fallback
        return _getCachedSamplesAsFallback('Unexpected error occurred: $e');
      }
    } else {
      // No network - try to load from cache
      return _getCachedSamplesAsFallback('No internet connection');
    }
  }

  /// Get specific sample by ID
  ///
  /// Tries to fetch from API first for fresh data, falls back to cache if needed.
  /// Caches the result for future offline access.
  @override
  Future<Either<Failure, SampleEntity>> getSampleById({
    required String sampleId,
    required String authToken,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        // Fetch from API for fresh data
        final SampleModel sampleModel = await remoteDataSource.getSampleById(
          sampleId: sampleId,
          authToken: authToken,
        );

        // Cache the fetched sample
        await localDataSource.cacheSample(sampleModel);

        // Convert to domain entity and return
        return Right(sampleModel.toEntity());
      } on AuthException catch (e) {
        return Left(AuthFailure(e.message));
      } on ServerException catch (e) {
        // Try cache as fallback
        return _getCachedSampleAsFallback(sampleId, e.message);
      } catch (e) {
        // Try cache as fallback
        return _getCachedSampleAsFallback(
          sampleId,
          'Unexpected error occurred: $e',
        );
      }
    } else {
      // No network - try cache
      return _getCachedSampleAsFallback(sampleId, 'No internet connection');
    }
  }

  /// Update existing sample
  ///
  /// Requires network connection for API call.
  /// Updates local cache with the updated data.
  @override
  Future<Either<Failure, SampleEntity>> updateSample({
    required String sampleId,
    required String title,
    required String description,
    required String authToken,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        // Update via API
        final SampleModel sampleModel = await remoteDataSource.updateSample(
          sampleId: sampleId,
          title: title,
          description: description,
          authToken: authToken,
        );

        // Update cache with new data
        await localDataSource.cacheSample(sampleModel);

        // Convert to domain entity and return
        return Right(sampleModel.toEntity());
      } on AuthException catch (e) {
        return Left(AuthFailure(e.message));
      } on ValidationException catch (e) {
        return Left(ValidationFailure(e.message));
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } catch (e) {
        return Left(ServerFailure('Unexpected error occurred: $e'));
      }
    } else {
      return const Left(ConnectionFailure('No internet connection'));
    }
  }

  /// Delete sample
  ///
  /// Requires network connection for API call.
  /// Removes sample from local cache after successful deletion.
  @override
  Future<Either<Failure, void>> deleteSample({
    required String sampleId,
    required String authToken,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        // Delete via API
        await remoteDataSource.deleteSample(
          sampleId: sampleId,
          authToken: authToken,
        );

        // Remove from cache
        await localDataSource.removeCachedSample(sampleId);

        return const Right(null);
      } on AuthException catch (e) {
        return Left(AuthFailure(e.message));
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } catch (e) {
        return Left(ServerFailure('Unexpected error occurred: $e'));
      }
    } else {
      return const Left(ConnectionFailure('No internet connection'));
    }
  }

  /// Helper method to get cached samples as fallback
  ///
  /// Used when API call fails but we want to show cached data instead of complete failure.
  /// Provides better user experience by showing some data rather than error.
  Future<Either<Failure, List<SampleEntity>>> _getCachedSamplesAsFallback(
    String originalError,
  ) async {
    try {
      final List<SampleModel> cachedModels = await localDataSource
          .getCachedSamples();
      final List<SampleEntity> entities = cachedModels
          .map((model) => model.toEntity())
          .toList();
      return Right(entities);
    } on CacheException {
      // No cache available, return original error
      return Left(ServerFailure(originalError));
    }
  }

  /// Helper method to get cached sample as fallback
  ///
  /// Used when API call for specific sample fails.
  /// Shows cached version if available, otherwise shows error.
  Future<Either<Failure, SampleEntity>> _getCachedSampleAsFallback(
    String sampleId,
    String originalError,
  ) async {
    try {
      final SampleModel cachedModel = await localDataSource.getCachedSample(
        sampleId,
      );
      return Right(cachedModel.toEntity());
    } on CacheException {
      // No cache available, return original error
      return Left(ServerFailure(originalError));
    }
  }
}
