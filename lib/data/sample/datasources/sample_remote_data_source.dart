import 'package:dio/dio.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/network/dio_client.dart';
import '../models/sample_model.dart';

/// Sample Remote Data Source Interface
///
/// Abstract class defining the contract for remote API operations.
/// This interface separates the data source contract from implementation,
/// enabling easy testing and potential implementation changes.
abstract class SampleRemoteDataSource {
  /// Create a new sample via API
  Future<SampleModel> createSample({
    required String title,
    required String description,
    required String authToken,
  });

  /// Get all samples for authenticated user via API
  Future<List<SampleModel>> getSamples({required String authToken});

  /// Get specific sample by ID via API
  Future<SampleModel> getSampleById({
    required String sampleId,
    required String authToken,
  });

  /// Update existing sample via API
  Future<SampleModel> updateSample({
    required String sampleId,
    required String title,
    required String description,
    required String authToken,
  });

  /// Delete sample via API
  Future<void> deleteSample({
    required String sampleId,
    required String authToken,
  });
}

/// Sample Remote Data Source Implementation
///
/// Concrete implementation that handles HTTP API communication.
/// Uses DioClient for network requests with proper error handling and authentication.
///
/// Key responsibilities:
/// - Make HTTP requests to REST API endpoints
/// - Handle authentication via Bearer tokens
/// - Parse JSON responses to SampleModel objects
/// - Convert network errors to appropriate exceptions
/// - Follow REST conventions (GET, POST, PUT, DELETE)
class SampleRemoteDataSourceImpl implements SampleRemoteDataSource {
  /// DioClient dependency for HTTP operations
  ///
  /// DioClient is a wrapper around Dio that provides:
  /// - Base URL configuration
  /// - Default headers and interceptors
  /// - Error handling and logging
  /// - Request/response transformation
  ///
  /// Injected via constructor - provided by GetIt service locator
  final DioClient dioClient;

  /// Constructor injection
  ///
  /// DioClient instance is registered in injection.dart and provided
  /// by GetIt when this data source is created.
  SampleRemoteDataSourceImpl({required this.dioClient});

  /// Create sample API endpoint: POST /api/samples
  ///
  /// Sends sample data to server and returns created sample with generated ID.
  ///
  /// Request flow:
  /// 1. Prepare request data (title, description)
  /// 2. Add Authorization header with Bearer token
  /// 3. Send POST request to /api/samples
  /// 4. Parse response JSON to SampleModel
  /// 5. Handle errors and convert to appropriate exceptions
  @override
  Future<SampleModel> createSample({
    required String title,
    required String description,
    required String authToken,
  }) async {
    try {
      // Prepare request payload
      final requestData = {'title': title, 'description': description};

      // Make POST request with authentication header
      final response = await dioClient.post(
        '/api/samples',
        data: requestData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $authToken', // JWT authentication
            'Content-Type': 'application/json',
          },
        ),
      );

      // Parse response and return SampleModel
      return SampleModel.fromJson(response.data);
    } on DioException catch (e) {
      // Handle specific HTTP errors
      if (e.response?.statusCode == 401) {
        throw AuthException('Authentication failed - invalid token');
      } else if (e.response?.statusCode == 400) {
        throw ValidationException('Invalid sample data provided');
      } else if (e.response?.statusCode == 500) {
        throw ServerException('Server error occurred');
      } else {
        throw ServerException('Network error: ${e.message}');
      }
    } catch (e) {
      // Handle unexpected errors
      throw ServerException('Unexpected error: $e');
    }
  }

  /// Get samples API endpoint: GET /api/samples
  ///
  /// Retrieves all samples belonging to the authenticated user.
  /// Server filters samples by user ID extracted from auth token.
  @override
  Future<List<SampleModel>> getSamples({required String authToken}) async {
    try {
      // Make GET request with authentication
      final response = await dioClient.get(
        '/api/samples',
        options: Options(headers: {'Authorization': 'Bearer $authToken'}),
      );

      // Parse response array to List<SampleModel>
      final List<dynamic> jsonList = response.data as List<dynamic>;
      return jsonList
          .map((json) => SampleModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw AuthException('Authentication failed - invalid token');
      } else if (e.response?.statusCode == 404) {
        throw ServerException('No samples found');
      } else {
        throw ServerException('Network error: ${e.message}');
      }
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  /// Get sample by ID API endpoint: GET /api/samples/{id}
  ///
  /// Retrieves detailed information for a specific sample.
  /// Server validates that user owns the sample before returning data.
  @override
  Future<SampleModel> getSampleById({
    required String sampleId,
    required String authToken,
  }) async {
    try {
      // Make GET request for specific sample
      final response = await dioClient.get(
        '/api/samples/$sampleId',
        options: Options(headers: {'Authorization': 'Bearer $authToken'}),
      );

      // Parse response to SampleModel
      return SampleModel.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw AuthException('Authentication failed - invalid token');
      } else if (e.response?.statusCode == 404) {
        throw ServerException('Sample not found');
      } else if (e.response?.statusCode == 403) {
        throw AuthException('Access denied - not your sample');
      } else {
        throw ServerException('Network error: ${e.message}');
      }
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  /// Update sample API endpoint: PUT /api/samples/{id}
  ///
  /// Updates existing sample data on the server.
  /// Server validates ownership before allowing updates.
  @override
  Future<SampleModel> updateSample({
    required String sampleId,
    required String title,
    required String description,
    required String authToken,
  }) async {
    try {
      // Prepare update payload
      final requestData = {'title': title, 'description': description};

      // Make PUT request to update sample
      final response = await dioClient.put(
        '/api/samples/$sampleId',
        data: requestData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $authToken',
            'Content-Type': 'application/json',
          },
        ),
      );

      // Return updated sample
      return SampleModel.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw AuthException('Authentication failed - invalid token');
      } else if (e.response?.statusCode == 404) {
        throw ServerException('Sample not found');
      } else if (e.response?.statusCode == 403) {
        throw AuthException('Access denied - not your sample');
      } else if (e.response?.statusCode == 400) {
        throw ValidationException('Invalid update data provided');
      } else {
        throw ServerException('Network error: ${e.message}');
      }
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  /// Delete sample API endpoint: DELETE /api/samples/{id}
  ///
  /// Permanently removes sample from server.
  /// Server validates ownership before allowing deletion.
  @override
  Future<void> deleteSample({
    required String sampleId,
    required String authToken,
  }) async {
    try {
      // Make DELETE request
      await dioClient.delete(
        '/api/samples/$sampleId',
        options: Options(headers: {'Authorization': 'Bearer $authToken'}),
      );

      // Delete successful - no response body expected
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw AuthException('Authentication failed - invalid token');
      } else if (e.response?.statusCode == 404) {
        throw ServerException('Sample not found');
      } else if (e.response?.statusCode == 403) {
        throw AuthException('Access denied - not your sample');
      } else {
        throw ServerException('Network error: ${e.message}');
      }
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }
}
