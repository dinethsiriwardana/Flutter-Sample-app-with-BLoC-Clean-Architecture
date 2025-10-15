import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/sample/entities/sample_entity.dart';
import '../../../domain/sample/usecases/sample_create_usecase.dart';
import '../../../domain/sample/usecases/sample_get_list_usecase.dart';
import '../../../domain/sample/usecases/sample_get_by_id_usecase.dart';
import '../../../domain/sample/usecases/sample_update_usecase.dart';
import '../../../domain/sample/usecases/sample_delete_usecase.dart';

part 'sample_event.dart';
part 'sample_state.dart';

/// Sample BLoC - Business Logic Component for Sample feature
///
/// This BLoC manages the state and business logic for all sample-related operations.
/// It follows the BLoC pattern for state management in Flutter applications.
///
/// Key responsibilities:
/// - Handle UI events and convert them to use case calls
/// - Manage loading, success, and error states
/// - Coordinate between multiple use cases
/// - Provide reactive state updates to UI components
/// - Maintain separation between UI and business logic
///
/// Dependencies (injected via constructor):
/// - All use cases for sample operations (CRUD)
/// - Each use case handles specific business logic
/// - Use cases are provided by GetIt service locator
class SampleBloc extends Bloc<SampleEvent, SampleState> {
  /// Use case for creating new samples
  ///
  /// Injected dependency that handles the business logic for sample creation.
  /// Called when user submits create sample form.
  final SampleCreateUseCase createUseCase;

  /// Use case for fetching samples list
  ///
  /// Handles loading all samples for the authenticated user.
  /// Called when samples list page loads or refreshes.
  final SampleGetListUseCase getListUseCase;

  /// Use case for fetching specific sample details
  ///
  /// Handles loading detailed information for a single sample.
  /// Called when user views or edits a specific sample.
  final SampleGetByIdUseCase getByIdUseCase;

  /// Use case for updating existing samples
  ///
  /// Handles the business logic for sample updates.
  /// Called when user submits edit sample form.
  final SampleUpdateUseCase updateUseCase;

  /// Use case for deleting samples
  ///
  /// Handles sample deletion logic and cleanup.
  /// Called when user confirms sample deletion.
  final SampleDeleteUseCase deleteUseCase;

  /// Constructor with dependency injection
  ///
  /// All use cases are injected via constructor and provided by GetIt service locator
  /// which is configured in injection.dart. This enables:
  /// - Easy testing with mock use cases
  /// - Loose coupling between BLoC and business logic
  /// - Consistent dependency management across the app
  SampleBloc({
    required this.createUseCase,
    required this.getListUseCase,
    required this.getByIdUseCase,
    required this.updateUseCase,
    required this.deleteUseCase,
  }) : super(const SampleInitial()) {
    // Register event handlers
    // Each event type is mapped to a specific handler method
    on<SampleCreateRequested>(_onCreateRequested);
    on<SampleListRequested>(_onListRequested);
    on<SampleDetailRequested>(_onDetailRequested);
    on<SampleUpdateRequested>(_onUpdateRequested);
    on<SampleDeleteRequested>(_onDeleteRequested);
    on<SampleRefreshRequested>(_onRefreshRequested);
    on<SampleReset>(_onReset);
  }

  /// Handle sample creation request
  ///
  /// Flow:
  /// 1. UI dispatches SampleCreateRequested event with form data
  /// 2. BLoC emits SampleLoading state
  /// 3. BLoC calls create use case with parameters
  /// 4. Use case calls repository, which calls data sources
  /// 5. On success: emit SampleCreateSuccess with created sample
  /// 6. On failure: emit SampleError with error message
  ///
  /// The auth token is passed from UI (obtained from auth state or local storage)
  Future<void> _onCreateRequested(
    SampleCreateRequested event,
    Emitter<SampleState> emit,
  ) async {
    emit(const SampleLoading());

    // Call create use case with parameters
    final result = await createUseCase(
      SampleCreateParams(
        title: event.title,
        description: event.description,
        authToken: event.authToken, // From authenticated user session
      ),
    );

    // Handle result using functional programming pattern
    result.fold(
      (failure) => emit(SampleError(message: failure.message)),
      (sample) => emit(SampleCreateSuccess(sample: sample)),
    );
  }

  /// Handle samples list request
  ///
  /// Used when:
  /// - Samples list page loads initially
  /// - User pulls to refresh the list
  /// - User navigates back to list after creating/editing
  ///
  /// Emits SampleListLoaded with list of samples on success
  Future<void> _onListRequested(
    SampleListRequested event,
    Emitter<SampleState> emit,
  ) async {
    emit(const SampleLoading());

    // Call get list use case
    final result = await getListUseCase(
      SampleGetListParams(
        authToken: event.authToken, // User authentication token
      ),
    );

    // Handle result
    result.fold(
      (failure) => emit(SampleError(message: failure.message)),
      (samples) => emit(SampleListLoaded(samples: samples)),
    );
  }

  /// Handle sample detail request
  ///
  /// Used when:
  /// - User taps on sample from list to view details
  /// - User navigates to edit sample page
  /// - Deep linking to specific sample
  ///
  /// Emits SampleDetailLoaded with sample details on success
  Future<void> _onDetailRequested(
    SampleDetailRequested event,
    Emitter<SampleState> emit,
  ) async {
    emit(const SampleLoading());

    // Call get by ID use case
    final result = await getByIdUseCase(
      SampleGetByIdParams(sampleId: event.sampleId, authToken: event.authToken),
    );

    // Handle result
    result.fold(
      (failure) => emit(SampleError(message: failure.message)),
      (sample) => emit(SampleDetailLoaded(sample: sample)),
    );
  }

  /// Handle sample update request
  ///
  /// Used when user submits edit sample form.
  /// Updates existing sample with new data.
  ///
  /// Emits SampleUpdateSuccess with updated sample on success
  Future<void> _onUpdateRequested(
    SampleUpdateRequested event,
    Emitter<SampleState> emit,
  ) async {
    emit(const SampleLoading());

    // Call update use case
    final result = await updateUseCase(
      SampleUpdateParams(
        sampleId: event.sampleId,
        title: event.title,
        description: event.description,
        authToken: event.authToken,
      ),
    );

    // Handle result
    result.fold(
      (failure) => emit(SampleError(message: failure.message)),
      (sample) => emit(SampleUpdateSuccess(sample: sample)),
    );
  }

  /// Handle sample deletion request
  ///
  /// Used when user confirms sample deletion.
  /// Permanently removes sample from server and cache.
  ///
  /// Emits SampleDeleteSuccess with deleted sample ID on success
  Future<void> _onDeleteRequested(
    SampleDeleteRequested event,
    Emitter<SampleState> emit,
  ) async {
    emit(const SampleLoading());

    // Call delete use case
    final result = await deleteUseCase(
      SampleDeleteParams(sampleId: event.sampleId, authToken: event.authToken),
    );

    // Handle result
    result.fold(
      (failure) => emit(SampleError(message: failure.message)),
      (success) => emit(SampleDeleteSuccess(sampleId: event.sampleId)),
    );
  }

  /// Handle refresh request
  ///
  /// Used for pull-to-refresh functionality.
  /// Reloads samples list with fresh data from API.
  Future<void> _onRefreshRequested(
    SampleRefreshRequested event,
    Emitter<SampleState> emit,
  ) async {
    // Use list request logic for refresh
    add(SampleListRequested(authToken: event.authToken));
  }

  /// Handle reset request
  ///
  /// Used to reset BLoC to initial state.
  /// Typically called when navigating away from sample feature.
  void _onReset(SampleReset event, Emitter<SampleState> emit) {
    emit(const SampleInitial());
  }
}
