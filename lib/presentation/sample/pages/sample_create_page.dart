import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/sample_bloc.dart';
import '../widgets/sample_form.dart';
import '../../../injection.dart' as di;

/// Sample Create Page - Form for creating new samples
///
/// This page provides a form interface for users to create new samples.
/// It integrates with SampleBloc for state management and handles form validation.
///
/// Key features:
/// - Form validation and input handling
/// - Real-time validation feedback
/// - Loading states during creation
/// - Success/error handling with user feedback
/// - Navigation back to list after successful creation
/// - Draft saving capabilities (future enhancement)
///
/// Integration:
/// - Uses BlocProvider to provide SampleBloc instance
/// - Receives auth token from navigation arguments
/// - Delegates form UI to SampleForm widget
/// - Handles BLoC state changes for user feedback
class SampleCreatePage extends StatelessWidget {
  const SampleCreatePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get auth token from navigation arguments
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final authToken = args?['authToken'] as String?;

    if (authToken == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Create Sample')),
        body: const Center(
          child: Text('Authentication required. Please login again.'),
        ),
      );
    }

    return BlocProvider(
      // Provide SampleBloc instance from dependency injection
      // GetIt service locator provides configured instance with all dependencies
      create: (context) => di.sl<SampleBloc>(),
      child: SampleCreateView(authToken: authToken),
    );
  }
}

/// Sample Create View - Internal view with BLoC integration
///
/// This widget handles the BLoC integration and state management
/// for the sample creation process. It listens to state changes
/// and provides appropriate user feedback.
class SampleCreateView extends StatelessWidget {
  final String authToken;

  const SampleCreateView({super.key, required this.authToken});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Sample'), centerTitle: true),
      body: BlocListener<SampleBloc, SampleState>(
        // Listen to state changes for user feedback
        listener: (context, state) {
          if (state is SampleCreateSuccess) {
            // Show success message
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Sample "${state.sample.title}" created successfully!',
                ),
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 3),
              ),
            );

            // Navigate back to list
            Navigator.of(context).pop();
          } else if (state is SampleError) {
            // Show error message
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Failed to create sample: ${state.message}'),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 5),
                action: SnackBarAction(
                  label: 'Dismiss',
                  textColor: Colors.white,
                  onPressed: () {
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  },
                ),
              ),
            );
          }
        },
        child: BlocBuilder<SampleBloc, SampleState>(
          builder: (context, state) {
            final isLoading = state is SampleLoading;

            return Stack(
              children: [
                // Main form content
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Instructions card
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.info_outline,
                                    color: Colors.blue[600],
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Create New Sample',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Fill in the details below to create a new sample. All fields are required.',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: Colors.grey[600]),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Sample form
                      SampleForm(
                        authToken: authToken,
                        isLoading: isLoading,
                        onSubmit: (title, description) {
                          // Trigger create sample event
                          context.read<SampleBloc>().add(
                            SampleCreateRequested(
                              title: title,
                              description: description,
                              authToken: authToken,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                // Loading overlay
                if (isLoading)
                  Container(
                    color: Colors.black26,
                    child: const Center(
                      child: Card(
                        child: Padding(
                          padding: EdgeInsets.all(24.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircularProgressIndicator(),
                              SizedBox(height: 16),
                              Text('Creating sample...'),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
