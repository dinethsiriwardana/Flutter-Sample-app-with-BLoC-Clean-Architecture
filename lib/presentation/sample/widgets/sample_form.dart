import 'package:flutter/material.dart';

/// Sample Form Widget - Reusable form for creating/editing samples
///
/// This widget provides a form interface for sample data input.
/// It handles validation, user input, and form submission.
///
/// Key features:
/// - Input validation with real-time feedback
/// - Character count for text fields
/// - Form state management
/// - Customizable for create/edit modes
/// - Accessibility support
/// - Responsive design
///
/// Used by:
/// - SampleCreatePage for new sample creation
/// - SampleEditPage for existing sample modification
class SampleForm extends StatefulWidget {
  /// Authentication token for API calls
  final String authToken;

  /// Whether form is in loading state
  final bool isLoading;

  /// Callback when form is submitted
  final void Function(String title, String description) onSubmit;

  /// Initial title value (for edit mode)
  final String? initialTitle;

  /// Initial description value (for edit mode)
  final String? initialDescription;

  /// Submit button text
  final String submitButtonText;

  const SampleForm({
    super.key,
    required this.authToken,
    required this.isLoading,
    required this.onSubmit,
    this.initialTitle,
    this.initialDescription,
    this.submitButtonText = 'Create Sample',
  });

  @override
  State<SampleForm> createState() => _SampleFormState();
}

class _SampleFormState extends State<SampleForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _titleFocusNode = FocusNode();
  final _descriptionFocusNode = FocusNode();

  // Validation constants
  static const int _maxTitleLength = 100;
  static const int _maxDescriptionLength = 500;
  static const int _minTitleLength = 3;
  static const int _minDescriptionLength = 10;

  @override
  void initState() {
    super.initState();

    // Set initial values if provided (for edit mode)
    if (widget.initialTitle != null) {
      _titleController.text = widget.initialTitle!;
    }
    if (widget.initialDescription != null) {
      _descriptionController.text = widget.initialDescription!;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _titleFocusNode.dispose();
    _descriptionFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Title field
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sample Title',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _titleController,
                    focusNode: _titleFocusNode,
                    enabled: !widget.isLoading,
                    maxLength: _maxTitleLength,
                    decoration: const InputDecoration(
                      hintText: 'Enter a descriptive title for your sample',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.title),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Title is required';
                      }
                      if (value.trim().length < _minTitleLength) {
                        return 'Title must be at least $_minTitleLength characters';
                      }
                      if (value.length > _maxTitleLength) {
                        return 'Title must be less than $_maxTitleLength characters';
                      }
                      return null;
                    },
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) {
                      _descriptionFocusNode.requestFocus();
                    },
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Description field
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Description',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _descriptionController,
                    focusNode: _descriptionFocusNode,
                    enabled: !widget.isLoading,
                    maxLength: _maxDescriptionLength,
                    maxLines: 5,
                    decoration: const InputDecoration(
                      hintText:
                          'Provide a detailed description of your sample...',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.description),
                      alignLabelWithHint: true,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Description is required';
                      }
                      if (value.trim().length < _minDescriptionLength) {
                        return 'Description must be at least $_minDescriptionLength characters';
                      }
                      if (value.length > _maxDescriptionLength) {
                        return 'Description must be less than $_maxDescriptionLength characters';
                      }
                      return null;
                    },
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) {
                      _submitForm();
                    },
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Submit button
          ElevatedButton.icon(
            onPressed: widget.isLoading ? null : _submitForm,
            icon: widget.isLoading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.save),
            label: Text(widget.submitButtonText),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(16),
              textStyle: const TextStyle(fontSize: 16),
            ),
          ),

          const SizedBox(height: 16),

          // Cancel button
          if (!widget.isLoading)
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),

          const SizedBox(height: 16),

          // Form tips
          Card(
            color: Colors.blue[50],
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.tips_and_updates, color: Colors.blue[600]),
                      const SizedBox(width: 8),
                      Text(
                        'Tips for better samples',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[800],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '• Use clear, descriptive titles\n'
                    '• Provide detailed descriptions\n'
                    '• Include relevant context and purpose\n'
                    '• Review before submitting',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.blue[700]),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Submit form after validation
  ///
  /// Validates form inputs and calls the onSubmit callback
  /// if validation passes. Provides user feedback for validation errors.
  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      final title = _titleController.text.trim();
      final description = _descriptionController.text.trim();

      // Call the submit callback
      widget.onSubmit(title, description);
    } else {
      // Show validation error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fix the errors above and try again.'),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }
}
