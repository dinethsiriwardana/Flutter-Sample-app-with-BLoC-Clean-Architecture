import '../../../domain/sample/entities/sample_entity.dart';

/// Sample Model - Data Transfer Object for API communication
///
/// This model handles conversion between:
/// - JSON data from API responses ↔ SampleModel objects
/// - SampleModel objects ↔ SampleEntity objects (domain layer)
///
/// Responsibilities:
/// - JSON serialization/deserialization for API communication
/// - Data transformation between layers
/// - Mapping API field names to domain entity properties
///
/// This follows Clean Architecture by keeping JSON parsing logic
/// in the data layer, separate from business entities.
class SampleModel {
  /// Fields match API response structure
  final String id;
  final String title;
  final String description;
  final String userId;
  final String createdAt; // API returns ISO 8601 string
  final String updatedAt; // API returns ISO 8601 string
  final String status;

  SampleModel({
    required this.id,
    required this.title,
    required this.description,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
  });

  /// Create SampleModel from JSON response
  ///
  /// Used when parsing API responses in SampleRemoteDataSource.
  /// Handles the conversion from raw JSON data to typed Dart objects.
  ///
  /// Example API response:
  /// {
  ///   "id": "123",
  ///   "title": "Sample Title",
  ///   "description": "Sample Description",
  ///   "user_id": "user123",
  ///   "created_at": "2024-01-01T10:00:00Z",
  ///   "updated_at": "2024-01-01T10:00:00Z",
  ///   "status": "active"
  /// }
  factory SampleModel.fromJson(Map<String, dynamic> json) {
    return SampleModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      userId: json['user_id'] as String, // API uses snake_case
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      status: json['status'] as String,
    );
  }

  /// Convert SampleModel to JSON for API requests
  ///
  /// Used when sending data to API (POST/PUT requests) in SampleRemoteDataSource.
  /// Converts Dart object to JSON format expected by the API.
  ///
  /// Returns Map<String, dynamic> that can be serialized to JSON string
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'user_id': userId, // Convert to API's snake_case format
      'created_at': createdAt,
      'updated_at': updatedAt,
      'status': status,
    };
  }

  /// Convert SampleModel to SampleEntity (domain layer)
  ///
  /// This method bridges the data layer and domain layer.
  /// It converts the data model (with string dates) to the domain entity
  /// (with DateTime objects) that business logic can work with.
  ///
  /// Used in SampleRepositoryImpl to convert API data to domain objects
  /// before returning to use cases.
  SampleEntity toEntity() {
    return SampleEntity(
      id: id,
      title: title,
      description: description,
      userId: userId,
      // Parse ISO 8601 strings to DateTime objects
      createdAt: DateTime.parse(createdAt),
      updatedAt: DateTime.parse(updatedAt),
      status: status,
    );
  }

  /// Create SampleModel from SampleEntity (domain layer)
  ///
  /// Used when converting domain entities to data models for API requests.
  /// This is typically used in update operations where we have a domain
  /// entity that needs to be sent to the API.
  factory SampleModel.fromEntity(SampleEntity entity) {
    return SampleModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      userId: entity.userId,
      // Convert DateTime objects to ISO 8601 strings for API
      createdAt: entity.createdAt.toIso8601String(),
      updatedAt: entity.updatedAt.toIso8601String(),
      status: entity.status,
    );
  }

  /// String representation for debugging
  @override
  String toString() {
    return 'SampleModel(id: $id, title: $title, userId: $userId, status: $status)';
  }
}
