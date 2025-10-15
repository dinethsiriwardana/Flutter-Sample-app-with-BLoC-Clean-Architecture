part of 'sample_bloc.dart';

/// Sample States - Represents different states of the sample feature
///
/// These states represent all possible conditions the sample feature can be in.
/// The UI rebuilds when the state changes, providing a reactive user experience.
///
/// States follow the State pattern and are immutable data classes.
/// Each state contains the data needed by UI components.
abstract class SampleState extends Equatable {
  const SampleState();

  @override
  List<Object> get props => [];
}

/// Initial state when BLoC is first created
///
/// Used when:
/// - BLoC is first instantiated
/// - After reset event
/// - Before any operations are performed
///
/// UI typically shows empty state or loading indicator
class SampleInitial extends SampleState {
  const SampleInitial();
}

/// Loading state during async operations
///
/// Used when:
/// - API calls are in progress
/// - Creating, reading, updating, or deleting samples
/// - Waiting for network responses
///
/// UI shows loading indicators, spinners, or skeleton screens
class SampleLoading extends SampleState {
  const SampleLoading();
}

/// State when samples list is successfully loaded
///
/// Used when:
/// - GET /api/samples request succeeds
/// - List refresh completes successfully
/// - After successful create/update/delete (to show updated list)
///
/// UI displays the list of samples
class SampleListLoaded extends SampleState {
  /// List of samples to display
  ///
  /// Contains SampleEntity objects from domain layer
  /// UI components can access sample properties for display
  final List<SampleEntity> samples;

  const SampleListLoaded({required this.samples});

  @override
  List<Object> get props => [samples];
}

/// State when sample details are successfully loaded
///
/// Used when:
/// - GET /api/samples/{id} request succeeds
/// - Sample details are fetched for viewing or editing
///
/// UI displays sample details or populates edit form
class SampleDetailLoaded extends SampleState {
  /// Sample details to display
  ///
  /// Contains full SampleEntity with all properties
  /// Used in detail view or to populate edit form
  final SampleEntity sample;

  const SampleDetailLoaded({required this.sample});

  @override
  List<Object> get props => [sample];
}

/// State when sample creation succeeds
///
/// Used when:
/// - POST /api/samples request succeeds
/// - New sample is successfully created
///
/// UI can show success message and navigate to list or details
class SampleCreateSuccess extends SampleState {
  /// Newly created sample with server-generated ID
  ///
  /// Contains the sample as returned from API
  /// Includes server-generated fields like ID, timestamps
  final SampleEntity sample;

  const SampleCreateSuccess({required this.sample});

  @override
  List<Object> get props => [sample];
}

/// State when sample update succeeds
///
/// Used when:
/// - PUT /api/samples/{id} request succeeds
/// - Sample is successfully updated
///
/// UI can show success message and display updated data
class SampleUpdateSuccess extends SampleState {
  /// Updated sample with new data
  ///
  /// Contains the sample as returned from API
  /// Includes updated fields and new timestamp
  final SampleEntity sample;

  const SampleUpdateSuccess({required this.sample});

  @override
  List<Object> get props => [sample];
}

/// State when sample deletion succeeds
///
/// Used when:
/// - DELETE /api/samples/{id} request succeeds
/// - Sample is successfully removed
///
/// UI can show success message and remove item from list
class SampleDeleteSuccess extends SampleState {
  /// ID of the deleted sample
  ///
  /// Used to identify which sample was deleted
  /// UI can use this to remove item from list or navigate away
  final String sampleId;

  const SampleDeleteSuccess({required this.sampleId});

  @override
  List<Object> get props => [sampleId];
}

/// Error state when operations fail
///
/// Used when:
/// - API requests fail (network, server, validation errors)
/// - Authentication errors
/// - Any unexpected errors occur
///
/// UI displays error messages and retry options
class SampleError extends SampleState {
  /// Error message to display to user
  ///
  /// Contains user-friendly error description
  /// Comes from Failure objects in domain layer
  /// Examples:
  /// - "No internet connection"
  /// - "Authentication failed"
  /// - "Sample not found"
  /// - "Invalid sample data"
  final String message;

  const SampleError({required this.message});

  @override
  List<Object> get props => [message];
}
