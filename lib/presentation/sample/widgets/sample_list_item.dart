import 'package:flutter/material.dart';
import '../../../domain/sample/entities/sample_entity.dart';

/// Sample List Item Widget - Individual item in samples list
///
/// This widget represents a single sample in the list view.
/// It displays key sample information and provides action buttons.
///
/// Key features:
/// - Displays sample title, description preview, and metadata
/// - Shows creation/update timestamps
/// - Provides tap action for navigation to details
/// - Quick action buttons for edit and delete
/// - Visual status indicators
/// - Responsive design for different screen sizes
///
/// Actions:
/// - onTap: Navigate to sample details
/// - onEdit: Navigate to edit sample
/// - onDelete: Show delete confirmation
class SampleListItem extends StatelessWidget {
  /// Sample entity to display
  final SampleEntity sample;

  /// Authentication token for actions
  final String authToken;

  /// Callback when item is tapped
  final VoidCallback onTap;

  /// Callback when edit button is pressed
  final VoidCallback onEdit;

  /// Callback when delete button is pressed
  final VoidCallback onDelete;

  const SampleListItem({
    super.key,
    required this.sample,
    required this.authToken,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row with title and status
              Row(
                children: [
                  // Sample title
                  Expanded(
                    child: Text(
                      sample.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  // Status indicator
                  _StatusChip(status: sample.status),
                ],
              ),

              const SizedBox(height: 8),

              // Description preview
              if (sample.description.isNotEmpty)
                Text(
                  sample.description,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

              const SizedBox(height: 12),

              // Footer row with metadata and actions
              Row(
                children: [
                  // Created date
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Created: ${_formatDate(sample.createdAt)}',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Colors.grey[500]),
                        ),
                        if (sample.updatedAt != sample.createdAt)
                          Text(
                            'Updated: ${_formatDate(sample.updatedAt)}',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: Colors.grey[500]),
                          ),
                      ],
                    ),
                  ),

                  // Action buttons
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Edit button
                      IconButton(
                        onPressed: onEdit,
                        icon: const Icon(Icons.edit),
                        tooltip: 'Edit sample',
                        iconSize: 20,
                        color: Colors.blue[600],
                      ),

                      // Delete button
                      IconButton(
                        onPressed: onDelete,
                        icon: const Icon(Icons.delete),
                        tooltip: 'Delete sample',
                        iconSize: 20,
                        color: Colors.red[600],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Format DateTime to readable string
  ///
  /// Converts DateTime objects to user-friendly display format.
  /// Shows relative time for recent dates, absolute dates for older ones.
  String _formatDate(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0) {
      // Today - show time
      return 'Today ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    } else if (difference.inDays == 1) {
      // Yesterday
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      // This week - show day
      final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      return weekdays[dateTime.weekday - 1];
    } else {
      // Older - show date
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }
}

/// Status chip widget for displaying sample status
///
/// Shows the current status of the sample with appropriate color coding.
/// Different statuses have different visual representations.
class _StatusChip extends StatelessWidget {
  final String status;

  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;

    // Determine colors based on status
    switch (status.toLowerCase()) {
      case 'active':
        backgroundColor = Colors.green[100]!;
        textColor = Colors.green[800]!;
        break;
      case 'inactive':
        backgroundColor = Colors.grey[200]!;
        textColor = Colors.grey[700]!;
        break;
      case 'pending':
        backgroundColor = Colors.orange[100]!;
        textColor = Colors.orange[800]!;
        break;
      case 'draft':
        backgroundColor = Colors.blue[100]!;
        textColor = Colors.blue[800]!;
        break;
      default:
        backgroundColor = Colors.grey[200]!;
        textColor = Colors.grey[700]!;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          color: textColor,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
