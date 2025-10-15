import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/sample_bloc.dart';
import '../../../domain/sample/entities/sample_entity.dart';
import '../sample_routes.dart';
import 'sample_list_item.dart';

/// Sample List View Widget - Displays list of samples with BLoC integration
///
/// This widget handles the UI presentation for the samples list.
/// It listens to SampleBloc state changes and updates the UI accordingly.
///
/// Key features:
/// - BlocBuilder integration for reactive UI updates
/// - Pull-to-refresh functionality
/// - Empty state handling
/// - Error state handling with retry options
/// - Loading state with progress indicators
/// - List item tap navigation to details
///
/// State handling:
/// - SampleInitial: Shows loading or empty state
/// - SampleLoading: Shows loading indicator
/// - SampleListLoaded: Shows list of samples
/// - SampleError: Shows error message with retry
/// - Other states: Shows appropriate messages
class SampleListView extends StatelessWidget {
  /// Authentication token for API calls
  ///
  /// Passed down from parent page and used for refresh operations
  /// and when navigating to other sample pages that need authentication.
  final String authToken;

  const SampleListView({super.key, required this.authToken});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SampleBloc, SampleState>(
      builder: (context, state) {
        // Handle different states
        if (state is SampleLoading) {
          return const _LoadingView();
        } else if (state is SampleListLoaded) {
          return _SampleListContent(
            samples: state.samples,
            authToken: authToken,
          );
        } else if (state is SampleError) {
          return _ErrorView(message: state.message, authToken: authToken);
        } else if (state is SampleCreateSuccess ||
            state is SampleUpdateSuccess ||
            state is SampleDeleteSuccess) {
          // After successful operations, reload the list
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.read<SampleBloc>().add(
              SampleListRequested(authToken: authToken),
            );
          });
          return const _LoadingView();
        } else {
          // Initial state or unknown state
          return _EmptyStateView(authToken: authToken);
        }
      },
    );
  }
}

/// Loading view widget
///
/// Displays loading indicator while samples are being fetched.
/// Used during initial load and refresh operations.
class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Loading samples...', style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}

/// Error view widget
///
/// Displays error message with retry functionality.
/// Used when API calls fail or network issues occur.
class _ErrorView extends StatelessWidget {
  final String message;
  final String authToken;

  const _ErrorView({required this.message, required this.authToken});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red[400]),
            const SizedBox(height: 16),
            Text(
              'Oops! Something went wrong',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                // Retry loading samples
                context.read<SampleBloc>().add(
                  SampleListRequested(authToken: authToken),
                );
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Empty state view widget
///
/// Displays when no samples exist or initial load.
/// Encourages user to create their first sample.
class _EmptyStateView extends StatelessWidget {
  final String authToken;

  const _EmptyStateView({required this.authToken});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inventory_2_outlined, size: 96, color: Colors.grey[400]),
            const SizedBox(height: 24),
            Text(
              'No samples yet',
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              'Create your first sample to get started',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {
                // Navigate to create sample page
                Navigator.pushNamed(
                  context,
                  '/sample/create',
                  arguments: {'authToken': authToken},
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('Create Sample'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextButton.icon(
              onPressed: () {
                // Load samples in case they exist but failed to load
                context.read<SampleBloc>().add(
                  SampleListRequested(authToken: authToken),
                );
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Refresh'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Sample list content widget
///
/// Displays the actual list of samples with pull-to-refresh.
/// Each list item is tappable and navigates to sample details.
class _SampleListContent extends StatelessWidget {
  final List<SampleEntity> samples;
  final String authToken;

  const _SampleListContent({required this.samples, required this.authToken});

  @override
  Widget build(BuildContext context) {
    if (samples.isEmpty) {
      return _EmptyStateView(authToken: authToken);
    }

    return RefreshIndicator(
      onRefresh: () async {
        // Trigger refresh
        context.read<SampleBloc>().add(
          SampleRefreshRequested(authToken: authToken),
        );

        // Wait for refresh to complete
        await Future.delayed(const Duration(milliseconds: 500));
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: samples.length,
        itemBuilder: (context, index) {
          final sample = samples[index];
          return SampleListItem(
            sample: sample,
            authToken: authToken,
            onTap: () => _navigateToSampleDetail(context, sample.id),
            onEdit: () => _navigateToSampleEdit(context, sample.id),
            onDelete: () => _showDeleteConfirmation(context, sample),
          );
        },
      ),
    );
  }

  /// Navigate to sample detail page
  ///
  /// Opens detailed view of the selected sample.
  /// User can view all sample information and access edit/delete actions.
  void _navigateToSampleDetail(BuildContext context, String sampleId) {
    SampleRoutes.navigateToDetail(context, sampleId, authToken);
  }

  /// Navigate to sample edit page
  ///
  /// Opens edit form for the selected sample.
  /// User can modify sample data and save changes.
  void _navigateToSampleEdit(BuildContext context, String sampleId) {
    Navigator.pushNamed(
      context,
      '/sample/edit',
      arguments: {'sampleId': sampleId, 'authToken': authToken},
    ).then((_) {
      // Refresh list when returning from edit
      context.read<SampleBloc>().add(SampleListRequested(authToken: authToken));
    });
  }

  /// Show delete confirmation dialog
  ///
  /// Displays confirmation dialog before deleting sample.
  /// Prevents accidental deletions and provides clear action.
  void _showDeleteConfirmation(BuildContext context, SampleEntity sample) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Delete Sample'),
          content: Text(
            'Are you sure you want to delete "${sample.title}"?\n\nThis action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                // Trigger delete
                context.read<SampleBloc>().add(
                  SampleDeleteRequested(
                    sampleId: sample.id,
                    authToken: authToken,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }
}
