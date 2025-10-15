import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/sample_bloc.dart';
import '../sample_routes.dart';
import '../widgets/sample_list_view.dart';
import '../../../injection.dart' as di;
import '../../../data/auth/datasources/auth_local_data_source.dart';

/// Sample List Page - Main page displaying list of user's samples
///
/// This page provides the entry point to the Sample feature and displays
/// all samples belonging to the authenticated user. It follows Flutter's
/// page-widget pattern and integrates with BLoC for state management.
///
/// Key features:
/// - Displays paginated list of samples
/// - Pull-to-refresh functionality
/// - Navigation to create new sample
/// - Navigation to sample details/edit
/// - Search and filter capabilities (future enhancement)
/// - Floating action button for quick create
///
/// Architecture integration:
/// - Uses BlocProvider to provide SampleBloc instance
/// - Gets auth token from local storage for API calls
/// - Delegates UI rendering to SampleListView widget
/// - Follows Clean Architecture separation of concerns
class SampleListPage extends StatefulWidget {
  const SampleListPage({super.key});

  @override
  State<SampleListPage> createState() => _SampleListPageState();
}

class _SampleListPageState extends State<SampleListPage> {
  String? _authToken;

  @override
  void initState() {
    super.initState();
    _loadAuthToken();
  }

  /// Load authentication token from local storage
  ///
  /// This method retrieves the user's authentication token from SharedPreferences
  /// via AuthLocalDataSource. The token is needed for all API calls.
  ///
  /// Flow:
  /// 1. Get AuthLocalDataSource instance from dependency injection
  /// 2. Retrieve auth token from local storage
  /// 3. Store token in state for use in BLoC events
  /// 4. Trigger initial data load once token is available
  Future<void> _loadAuthToken() async {
    try {
      // Get auth local data source from dependency injection
      // GetIt service locator provides the configured instance
      final authLocalDataSource = di.sl<AuthLocalDataSource>();

      // Retrieve stored auth token
      final token = await authLocalDataSource.getAuthToken();

      if (mounted) {
        setState(() {
          _authToken = token;
        });

        // Load samples once token is available
        if (token != null && context.mounted) {
          context.read<SampleBloc>().add(SampleListRequested(authToken: token));
        }
      }
    } catch (e) {
      // Handle error - token not available or invalid
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Authentication required. Please login again.'),
            backgroundColor: Colors.red,
          ),
        );

        // Could navigate to login page here
        // Navigator.pushReplacementNamed(context, '/login');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App bar with title and action buttons
      appBar: AppBar(
        title: const Text('Samples'),
        centerTitle: true,
        actions: [
          // Refresh button
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _authToken != null
                ? () {
                    context.read<SampleBloc>().add(
                      SampleRefreshRequested(authToken: _authToken!),
                    );
                  }
                : null,
            tooltip: 'Refresh samples',
          ),
          // Search button (future enhancement)
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: Implement search functionality
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Search feature coming soon!')),
              );
            },
            tooltip: 'Search samples',
          ),
        ],
      ),

      // Main content area
      body: _authToken == null
          ? const Center(child: CircularProgressIndicator())
          : SampleListView(authToken: _authToken!),

      // Floating action button for creating new sample
      floatingActionButton: _authToken != null
          ? FloatingActionButton(
              onPressed: () => _navigateToCreateSample(),
              tooltip: 'Create new sample',
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  /// Navigate to create sample page
  ///
  /// Opens the sample creation page where user can enter details
  /// for a new sample. After successful creation, returns to list
  /// with updated data.
  void _navigateToCreateSample() async {
    final result = await SampleRoutes.navigateToCreate(context, _authToken!);
    if (result == true && context.mounted) {
      // Refresh list when returning from create page with successful creation
      context.read<SampleBloc>().add(
        SampleListRequested(authToken: _authToken!),
      );
    }
  }
}
