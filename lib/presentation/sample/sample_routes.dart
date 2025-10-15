import 'package:flutter/material.dart';
import 'pages/sample_list_page.dart';
import 'pages/sample_create_page.dart';
import 'pages/sample_detail_page.dart';

/// Sample Routes Configuration
///
/// This file defines all routes for the Sample feature.
/// It provides a centralized way to manage navigation
/// and ensures type-safe route parameters.
///
/// Usage:
/// - Register routes in main MaterialApp
/// - Navigate using Navigator.pushNamed()
/// - Pass arguments using route settings
///
/// Route Structure:
/// - /sample-list: Main samples list page
/// - /sample-create: Create new sample page
/// - /sample-detail: View sample details page
///
/// Authentication:
/// - All routes require authentication token
/// - Token passed via route arguments
/// - Redirects to login if token missing
class SampleRoutes {
  /// Route name constants for type safety
  static const String sampleList = '/sample-list';
  static const String sampleCreate = '/sample-create';
  static const String sampleDetail = '/sample-detail';

  /// Route generator function
  ///
  /// This function is called by Flutter's navigation system
  /// to generate routes dynamically based on route settings.
  ///
  /// Usage in MaterialApp:
  /// ```dart
  /// MaterialApp(
  ///   onGenerateRoute: SampleRoutes.generateRoute,
  ///   initialRoute: SampleRoutes.sampleList,
  /// )
  /// ```
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case sampleList:
        return MaterialPageRoute(
          builder: (_) => const SampleListPage(),
          settings: settings,
        );

      case sampleCreate:
        // Arguments: { 'authToken': String }
        return MaterialPageRoute(
          builder: (_) => const SampleCreatePage(),
          settings: settings,
        );

      case sampleDetail:
        // Arguments: { 'sampleId': String, 'authToken': String }
        return MaterialPageRoute(
          builder: (_) => const SampleDetailPage(),
          settings: settings,
        );

      default:
        return MaterialPageRoute(builder: (_) => const SampleNotFoundPage());
    }
  }

  /// Navigation helper methods for type-safe navigation
  /// These methods ensure correct argument passing and route names

  /// Navigate to samples list page
  ///
  /// Usage:
  /// ```dart
  /// SampleRoutes.navigateToList(context, authToken);
  /// ```
  static Future<void> navigateToList(BuildContext context, String authToken) {
    return Navigator.pushNamedAndRemoveUntil(
      context,
      sampleList,
      (route) => false,
      arguments: {'authToken': authToken},
    );
  }

  /// Navigate to create sample page
  ///
  /// Returns true if sample was created successfully
  ///
  /// Usage:
  /// ```dart
  /// final created = await SampleRoutes.navigateToCreate(context, authToken);
  /// if (created == true) {
  ///   // Refresh list
  /// }
  /// ```
  static Future<bool?> navigateToCreate(
    BuildContext context,
    String authToken,
  ) {
    return Navigator.pushNamed<bool>(
      context,
      sampleCreate,
      arguments: {'authToken': authToken},
    );
  }

  /// Navigate to sample detail page
  ///
  /// Usage:
  /// ```dart
  /// SampleRoutes.navigateToDetail(context, sample.id, authToken);
  /// ```
  static Future<void> navigateToDetail(
    BuildContext context,
    String sampleId,
    String authToken,
  ) {
    return Navigator.pushNamed(
      context,
      sampleDetail,
      arguments: {'sampleId': sampleId, 'authToken': authToken},
    );
  }

  /// Navigate back to previous page
  ///
  /// Usage:
  /// ```dart
  /// SampleRoutes.navigateBack(context);
  /// ```
  static void navigateBack(BuildContext context) {
    Navigator.of(context).pop();
  }

  /// Navigate back with result
  ///
  /// Usage:
  /// ```dart
  /// SampleRoutes.navigateBackWithResult(context, true);
  /// ```
  static void navigateBackWithResult<T>(BuildContext context, T result) {
    Navigator.of(context).pop(result);
  }
}

/// Sample Not Found Page
///
/// Displayed when user navigates to invalid sample route
/// Provides user-friendly error page with navigation options
class SampleNotFoundPage extends StatelessWidget {
  const SampleNotFoundPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page Not Found'), centerTitle: true),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 80, color: Colors.grey),
              const SizedBox(height: 24),
              Text(
                'Page Not Found',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'The page you are looking for does not exist.',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(color: Colors.grey[600]),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    SampleRoutes.sampleList,
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.home),
                label: const Text('Go to Samples'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Route Arguments Helper Classes
///
/// These classes provide type safety for route arguments
/// and help prevent runtime errors from missing or incorrect parameters

/// Arguments for Sample List page
class SampleListArguments {
  final String authToken;

  const SampleListArguments({required this.authToken});

  /// Create from route arguments map
  static SampleListArguments? fromMap(Map<String, dynamic>? args) {
    if (args == null) return null;
    final authToken = args['authToken'] as String?;
    if (authToken == null) return null;
    return SampleListArguments(authToken: authToken);
  }

  /// Convert to route arguments map
  Map<String, dynamic> toMap() {
    return {'authToken': authToken};
  }
}

/// Arguments for Sample Create page
class SampleCreateArguments {
  final String authToken;

  const SampleCreateArguments({required this.authToken});

  /// Create from route arguments map
  static SampleCreateArguments? fromMap(Map<String, dynamic>? args) {
    if (args == null) return null;
    final authToken = args['authToken'] as String?;
    if (authToken == null) return null;
    return SampleCreateArguments(authToken: authToken);
  }

  /// Convert to route arguments map
  Map<String, dynamic> toMap() {
    return {'authToken': authToken};
  }
}

/// Arguments for Sample Detail page
class SampleDetailArguments {
  final String sampleId;
  final String authToken;

  const SampleDetailArguments({
    required this.sampleId,
    required this.authToken,
  });

  /// Create from route arguments map
  static SampleDetailArguments? fromMap(Map<String, dynamic>? args) {
    if (args == null) return null;
    final sampleId = args['sampleId'] as String?;
    final authToken = args['authToken'] as String?;
    if (sampleId == null || authToken == null) return null;
    return SampleDetailArguments(sampleId: sampleId, authToken: authToken);
  }

  /// Convert to route arguments map
  Map<String, dynamic> toMap() {
    return {'sampleId': sampleId, 'authToken': authToken};
  }
}
