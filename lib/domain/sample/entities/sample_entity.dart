import 'package:equatable/equatable.dart';

/// Sample Entity - Core business object representing a sample data model
///
/// This entity follows Clean Architecture principles and represents
/// the core business model for sample data, independent of any external frameworks.
///
/// Uses Equatable for value equality comparison which is essential for BLoC pattern
/// to determine when state changes occur.
class SampleEntity extends Equatable {
  /// Unique identifier for the sample
  final String id;

  /// Title/name of the sample
  final String title;

  /// Detailed description of the sample
  final String description;

  /// User ID who created this sample - used for authentication tracking
  final String userId;

  /// Timestamp when the sample was created
  final DateTime createdAt;

  /// Timestamp when the sample was last updated
  final DateTime updatedAt;

  /// Sample status (active, inactive, pending, etc.)
  final String status;

  const SampleEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
  });

  /// Creates a copy of this entity with updated fields
  /// This is useful for updating specific fields while keeping others unchanged
  SampleEntity copyWith({
    String? id,
    String? title,
    String? description,
    String? userId,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? status,
  }) {
    return SampleEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      status: status ?? this.status,
    );
  }

  /// Equatable props - used for comparing instances
  /// When these properties change, BLoC will recognize it as a state change
  @override
  List<Object?> get props => [
    id,
    title,
    description,
    userId,
    createdAt,
    updatedAt,
    status,
  ];

  /// String representation for debugging
  @override
  String toString() {
    return 'SampleEntity(id: $id, title: $title, description: $description, userId: $userId, status: $status)';
  }
}
