import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import '../../shared/theme/colors.dart';

enum SnackBarType { success, error, info }

class CustomSnackBar extends SnackBar {
  CustomSnackBar({
    super.key,
    required String message,
    required SnackBarType type,
    super.duration = const Duration(seconds: 3),
    super.action,
    double? width, // Add width parameter
  }) : super(
         content: SizedBox(
           width: width ?? 150,
           child: AutoSizeText(
             message,
             style: const TextStyle(
               color: AppColors.white,
               fontWeight: FontWeight.w500,
             ),
             textAlign: TextAlign.center,
             maxLines: 1,
           ),
         ),
         backgroundColor: _getBackgroundColor(type).withAlpha(250),
         behavior: SnackBarBehavior.floating,
         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
         width: width ?? 150, // Set width if provided
         padding: EdgeInsets.all(8),
       );

  static Color _getBackgroundColor(SnackBarType type) {
    switch (type) {
      case SnackBarType.success:
        return AppColors.success;
      case SnackBarType.error:
        return AppColors.error;
      case SnackBarType.info:
        return AppColors.primaryBlue;
    }
  }

  static void show(
    BuildContext context, {
    required String message,
    required SnackBarType type,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
    double? width, // Add width parameter
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      CustomSnackBar(
        message: message,
        type: type,
        duration: duration,
        action: action,
        width: width, // Pass width to constructor
      ),
    );
  }
}
