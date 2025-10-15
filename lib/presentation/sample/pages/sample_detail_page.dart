import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/sample_bloc.dart';
import '../../../domain/sample/entities/sample_entity.dart';
import '../../../injection.dart' as di;

/// Sample Detail Page - Displays detailed view of a single sample
///
/// This page provides comprehensive information about a selected sample.
/// It demonstrates Clean Architecture principles with proper data flow.
///
/// Key features:
/// - Detailed sample information display
/// - Edit and delete action buttons
/// - Status indicator with color coding
/// - Responsive design for different screen sizes
/// - Loading states and error handling
/// - Optimistic updates for better UX
///
/// Navigation:
/// - Accessed from SampleListPage when user taps on a sample item
/// - Can navigate to edit page for sample modification
/// - Returns to list after deletion
///
/// Dependencies:
/// - SampleBloc: For state management and data operations
/// - SampleEntity: Domain model for sample data
/// - Authentication token: For API authorization
class SampleDetailPage extends StatelessWidget {
  static const String routeName = '/sample-detail';

  const SampleDetailPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Get arguments from navigation
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final sampleId = args?['sampleId'] as String?;
    final authToken = args?['authToken'] as String?;

    // Validate required arguments
    if (sampleId == null || authToken == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Sample Details')),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: Colors.red),
              SizedBox(height: 16),
              Text('Missing required information. Please try again.'),
            ],
          ),
        ),
      );
    }

    return BlocProvider(
      // Provide SampleBloc instance from dependency injection
      create: (context) => di.sl<SampleBloc>()
        // Load sample details immediately
        ..add(SampleDetailRequested(sampleId: sampleId, authToken: authToken)),
      child: SampleDetailView(sampleId: sampleId, authToken: authToken),
    );
  }
}

/// Sample Detail View - Internal view with BLoC integration
///
/// This widget handles the BLoC state management and UI updates
/// for the sample detail display and actions.
class SampleDetailView extends StatelessWidget {
  final String sampleId;
  final String authToken;

  const SampleDetailView({
    Key? key,
    required this.sampleId,
    required this.authToken,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<SampleBloc, SampleState>(
        listener: (context, state) {
          if (state is SampleDeleteSuccess) {
            // Show success message and navigate back
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Sample deleted successfully!'),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.of(context).pop();
          } else if (state is SampleError) {
            // Show error message
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: ${state.message}'),
                backgroundColor: Colors.red,
                action: SnackBarAction(
                  label: 'Retry',
                  textColor: Colors.white,
                  onPressed: () {
                    // Retry loading sample details
                    context.read<SampleBloc>().add(
                      SampleDetailRequested(
                        sampleId: sampleId,
                        authToken: authToken,
                      ),
                    );
                  },
                ),
              ),
            );
          }
        },
        child: BlocBuilder<SampleBloc, SampleState>(
          builder: (context, state) {
            if (state is SampleLoading) {
              return _buildLoadingView(context);
            } else if (state is SampleDetailLoaded) {
              return _buildDetailView(context, state.sample);
            } else if (state is SampleError) {
              return _buildErrorView(context, state.message);
            } else {
              return _buildInitialView(context);
            }
          },
        ),
      ),
    );
  }

  /// Builds loading view with progress indicator
  Widget _buildLoadingView(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sample Details'), centerTitle: true),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Loading sample details...'),
          ],
        ),
      ),
    );
  }

  /// Builds error view with retry option
  Widget _buildErrorView(BuildContext context, String message) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sample Details'), centerTitle: true),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'Failed to load sample details',
                style: Theme.of(context).textTheme.titleLarge,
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
                  context.read<SampleBloc>().add(
                    SampleDetailRequested(
                      sampleId: sampleId,
                      authToken: authToken,
                    ),
                  );
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds initial view (should not be visible in normal flow)
  Widget _buildInitialView(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sample Details'), centerTitle: true),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.hourglass_empty, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('Initializing...'),
          ],
        ),
      ),
    );
  }

  /// Builds detailed view of the sample
  Widget _buildDetailView(BuildContext context, SampleEntity sample) {
    return Scaffold(
      appBar: AppBar(
        title: Text(sample.title),
        centerTitle: true,
        actions: [
          // Edit action
          IconButton(
            onPressed: () {
              // Navigate to edit page (future enhancement)
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Edit functionality coming soon!'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            icon: const Icon(Icons.edit),
            tooltip: 'Edit Sample',
          ),
          // Delete action
          IconButton(
            onPressed: () => _showDeleteConfirmation(context, sample),
            icon: const Icon(Icons.delete),
            tooltip: 'Delete Sample',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Status card
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    _buildStatusIndicator(sample.status),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Status',
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(color: Colors.grey[600]),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            sample.status.toUpperCase(),
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Main information card
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title section
                    _buildInfoSection(
                      context,
                      'Title',
                      sample.title,
                      Icons.title,
                    ),

                    const Divider(height: 32),

                    // Description section
                    _buildInfoSection(
                      context,
                      'Description',
                      sample.description.isNotEmpty
                          ? sample.description
                          : 'No description provided',
                      Icons.description,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Metadata card
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sample Information',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Sample ID
                    _buildMetadataRow(context, 'Sample ID', sample.id),

                    const SizedBox(height: 12),

                    // User ID
                    _buildMetadataRow(context, 'Owner ID', sample.userId),

                    const SizedBox(height: 12),

                    // Created date
                    _buildMetadataRow(
                      context,
                      'Created',
                      _formatDateTime(sample.createdAt),
                    ),

                    const SizedBox(height: 12),

                    // Updated date
                    _buildMetadataRow(
                      context,
                      'Last Updated',
                      _formatDateTime(sample.updatedAt),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // Navigate to edit page (future enhancement)
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Edit functionality coming soon!'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    icon: const Icon(Icons.edit),
                    label: const Text('Edit'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _showDeleteConfirmation(context, sample),
                    icon: const Icon(Icons.delete),
                    label: const Text('Delete'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Builds status indicator with color coding
  Widget _buildStatusIndicator(String status) {
    Color color;
    IconData icon;

    switch (status.toLowerCase()) {
      case 'active':
        color = Colors.green;
        icon = Icons.check_circle;
        break;
      case 'inactive':
        color = Colors.grey;
        icon = Icons.pause_circle;
        break;
      case 'pending':
        color = Colors.orange;
        icon = Icons.pending;
        break;
      default:
        color = Colors.blue;
        icon = Icons.info;
    }

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }

  /// Builds information section with icon and label
  Widget _buildInfoSection(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: Colors.grey[600]),
            const SizedBox(width: 8),
            Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Text(value, style: Theme.of(context).textTheme.bodyLarge),
        ),
      ],
    );
  }

  /// Builds metadata row with label and value
  Widget _buildMetadataRow(BuildContext context, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(value, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ],
    );
  }

  /// Formats DateTime to readable string
  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} '
        '${dateTime.hour.toString().padLeft(2, '0')}:'
        '${dateTime.minute.toString().padLeft(2, '0')}';
  }

  /// Shows delete confirmation dialog
  void _showDeleteConfirmation(BuildContext context, SampleEntity sample) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Delete Sample'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Are you sure you want to delete "${sample.title}"?'),
              const SizedBox(height: 8),
              const Text(
                'This action cannot be undone.',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                // Trigger delete event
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
