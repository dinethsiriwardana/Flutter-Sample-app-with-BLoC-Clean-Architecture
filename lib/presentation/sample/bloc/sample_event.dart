part of 'sample_bloc.dart';

/// Sample Events - User interactions and external triggers
///
/// These events represent all possible user actions and external triggers
/// that can occur in the sample feature. Each event carries the data needed
/// to perform the requested operation.
///
/// Events are dispatched from UI components and handled by the SampleBloc.
/// They follow the Command pattern and are immutable data classes.
abstract class SampleEvent extends Equatable {
  const SampleEvent();

  @override
  List<Object> get props => [];
}

/// Event to request creation of a new sample
///
/// Triggered when:
/// - User submits create sample form
/// - Contains form data and authentication token
class SampleCreateRequested extends SampleEvent {
  /// Title of the new sample (from form input)
  final String title;

  /// Description of the new sample (from form input)
  final String description;

  /// Authentication token for API authorization
  /// Obtained from:
  /// - Current user session (AuthBloc state)
  /// - Local storage (SharedPreferences via AuthLocalDataSource)
  /// - Passed through UI components to ensure API calls are authenticated
  final String authToken;

  const SampleCreateRequested({
    required this.title,
    required this.description,
    required this.authToken,
  });

  @override
  List<Object> get props => [title, description, authToken];
}

/// Event to request list of user's samples
///
/// Triggered when:
/// - Samples list page loads initially
/// - User navigates to samples list
/// - After successful create/update/delete operations (to refresh list)
class SampleListRequested extends SampleEvent {
  /// Authentication token for API authorization
  /// Used to:
  /// - Authenticate API request
  /// - Filter samples by current user (server-side)
  /// - Ensure user only sees their own samples
  final String authToken;

  const SampleListRequested({required this.authToken});

  @override
  List<Object> get props => [authToken];
}

/// Event to request details of a specific sample
///
/// Triggered when:
/// - User taps on sample from list
/// - User navigates to sample edit page
/// - Deep linking to specific sample
/// - Need to reload sample details
class SampleDetailRequested extends SampleEvent {
  /// ID of the sample to retrieve
  final String sampleId;

  /// Authentication token for API authorization
  /// Ensures user can only access their own samples
  final String authToken;

  const SampleDetailRequested({
    required this.sampleId,
    required this.authToken,
  });

  @override
  List<Object> get props => [sampleId, authToken];
}

/// Event to request update of an existing sample
///
/// Triggered when:
/// - User submits edit sample form
/// - Contains updated data and sample ID
class SampleUpdateRequested extends SampleEvent {
  /// ID of the sample to update
  final String sampleId;

  /// New title for the sample
  final String title;

  /// New description for the sample
  final String description;

  /// Authentication token for API authorization
  /// Ensures user can only update their own samples
  final String authToken;

  const SampleUpdateRequested({
    required this.sampleId,
    required this.title,
    required this.description,
    required this.authToken,
  });

  @override
  List<Object> get props => [sampleId, title, description, authToken];
}

/// Event to request deletion of a sample
///
/// Triggered when:
/// - User confirms sample deletion in confirmation dialog
/// - Contains sample ID and authentication token
class SampleDeleteRequested extends SampleEvent {
  /// ID of the sample to delete
  final String sampleId;

  /// Authentication token for API authorization
  /// Ensures user can only delete their own samples
  final String authToken;

  const SampleDeleteRequested({
    required this.sampleId,
    required this.authToken,
  });

  @override
  List<Object> get props => [sampleId, authToken];
}

/// Event to request refresh of samples list
///
/// Triggered when:
/// - User performs pull-to-refresh gesture
/// - User taps refresh button
/// - App comes back to foreground (optional)
class SampleRefreshRequested extends SampleEvent {
  /// Authentication token for API authorization
  final String authToken;

  const SampleRefreshRequested({required this.authToken});

  @override
  List<Object> get props => [authToken];
}

/// Event to reset BLoC to initial state
///
/// Triggered when:
/// - User navigates away from sample feature
/// - Need to clear current state
/// - App logout (to clear sensitive data)
class SampleReset extends SampleEvent {
  const SampleReset();
}
