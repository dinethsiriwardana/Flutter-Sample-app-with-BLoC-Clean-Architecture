import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../utils/responsive_utils.dart';

class RoundTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final bool readOnly;
  final int? maxLines;
  final int? minLines;
  final TextCapitalization textCapitalization;
  final bool enabled;
  final FocusNode? focusNode;
  final Color? fillColor;
  final Color? borderColor;
  final double? borderRadius;
  final EdgeInsets? contentPadding;

  const RoundTextField({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
    this.validator,
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.maxLines = 1,
    this.minLines,
    this.textCapitalization = TextCapitalization.none,
    this.enabled = true,
    this.focusNode,
    this.fillColor,
    this.borderColor,
    this.borderRadius,
    this.contentPadding,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final defaultFillColor = isDark ? AppColors.darkSurface : AppColors.white;
    final defaultBorderColor = isDark
        ? AppColors.darkTextHint
        : AppColors.textHint;
    final defaultBorderRadius = context.spacing16;

    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      onChanged: onChanged,
      onTap: onTap,
      readOnly: readOnly,
      maxLines: maxLines,
      minLines: minLines,
      textCapitalization: textCapitalization,
      enabled: enabled,
      focusNode: focusNode,
      style: TextStyle(
        fontSize: context.fontSizeBase,
        color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
      ),
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        prefixIcon: prefixIcon != null
            ? Icon(
                prefixIcon,
                size: context.iconSizeBase,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.textSecondary,
              )
            : null,
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: fillColor ?? defaultFillColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? defaultBorderRadius,
          ),
          borderSide: BorderSide(
            color: borderColor ?? defaultBorderColor,
            width: 1.0,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? defaultBorderRadius,
          ),
          borderSide: BorderSide(
            color: borderColor ?? defaultBorderColor,
            width: 1.0,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? defaultBorderRadius,
          ),
          borderSide: BorderSide(
            color: isDark ? AppColors.darkPrimaryBlue : AppColors.primaryBlue,
            width: 2.0,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? defaultBorderRadius,
          ),
          borderSide: const BorderSide(color: AppColors.error, width: 1.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? defaultBorderRadius,
          ),
          borderSide: const BorderSide(color: AppColors.error, width: 2.0),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? defaultBorderRadius,
          ),
          borderSide: BorderSide(
            color: isDark
                ? AppColors.darkTextHint.withValues(alpha: 0.3)
                : AppColors.textHint.withValues(alpha: 0.3),
            width: 1.0,
          ),
        ),
        contentPadding:
            contentPadding ??
            EdgeInsets.symmetric(
              horizontal: context.spacing16,
              vertical: context.spacing16,
            ),
        labelStyle: TextStyle(
          fontSize: context.fontSizeBase,
          color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
        ),
        hintStyle: TextStyle(
          fontSize: context.fontSizeBase,
          color: isDark ? AppColors.darkTextHint : AppColors.textHint,
        ),
        errorStyle: TextStyle(
          fontSize: context.fontSizeSmall,
          color: AppColors.error,
        ),
      ),
    );
  }
}

/// A specialized round text field for password input
class RoundPasswordField extends StatefulWidget {
  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool enabled;
  final FocusNode? focusNode;
  final Color? fillColor;
  final Color? borderColor;
  final double? borderRadius;

  const RoundPasswordField({
    super.key,
    this.controller,
    this.labelText = 'Password',
    this.hintText = 'Enter your password',
    this.validator,
    this.onChanged,
    this.enabled = true,
    this.focusNode,
    this.fillColor,
    this.borderColor,
    this.borderRadius,
  });

  @override
  State<RoundPasswordField> createState() => _RoundPasswordFieldState();
}

class _RoundPasswordFieldState extends State<RoundPasswordField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return RoundTextField(
      controller: widget.controller,
      labelText: widget.labelText,
      hintText: widget.hintText,
      prefixIcon: Icons.lock_outline,
      suffixIcon: IconButton(
        icon: Icon(
          _obscureText
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          size: context.iconSizeBase,
          color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
        ),
        onPressed: () {
          setState(() {
            _obscureText = !_obscureText;
          });
        },
      ),
      obscureText: _obscureText,
      validator: widget.validator,
      onChanged: widget.onChanged,
      enabled: widget.enabled,
      focusNode: widget.focusNode,
      fillColor: widget.fillColor,
      borderColor: widget.borderColor,
      borderRadius: widget.borderRadius,
    );
  }
}

/// A specialized round text field for email input
class RoundEmailField extends StatelessWidget {
  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool enabled;
  final FocusNode? focusNode;
  final Color? fillColor;
  final Color? borderColor;
  final double? borderRadius;

  const RoundEmailField({
    super.key,
    this.controller,
    this.labelText = 'Email',
    this.hintText = 'Enter your email',
    this.validator,
    this.onChanged,
    this.enabled = true,
    this.focusNode,
    this.fillColor,
    this.borderColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return RoundTextField(
      controller: controller,
      labelText: labelText,
      hintText: hintText,
      prefixIcon: Icons.email_outlined,
      keyboardType: TextInputType.emailAddress,
      validator: validator ?? _defaultEmailValidator,
      onChanged: onChanged,
      enabled: enabled,
      focusNode: focusNode,
      fillColor: fillColor,
      borderColor: borderColor,
      borderRadius: borderRadius,
    );
  }

  String? _defaultEmailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }
}

/// A specialized round text field for phone number input
class RoundPhoneField extends StatelessWidget {
  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool enabled;
  final FocusNode? focusNode;
  final Color? fillColor;
  final Color? borderColor;
  final double? borderRadius;

  const RoundPhoneField({
    super.key,
    this.controller,
    this.labelText = 'Phone Number',
    this.hintText = 'Enter your phone number',
    this.validator,
    this.onChanged,
    this.enabled = true,
    this.focusNode,
    this.fillColor,
    this.borderColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return RoundTextField(
      controller: controller,
      labelText: labelText,
      hintText: hintText,
      prefixIcon: Icons.phone_outlined,
      keyboardType: TextInputType.phone,
      validator: validator ?? _defaultPhoneValidator,
      onChanged: onChanged,
      enabled: enabled,
      focusNode: focusNode,
      fillColor: fillColor,
      borderColor: borderColor,
      borderRadius: borderRadius,
    );
  }

  String? _defaultPhoneValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your phone number';
    }
    if (value.length < 10) {
      return 'Please enter a valid phone number';
    }
    return null;
  }
}

/// A specialized round text field for OTP input
class RoundOTPField extends StatelessWidget {
  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool enabled;
  final FocusNode? focusNode;
  final Color? fillColor;
  final Color? borderColor;
  final double? borderRadius;

  const RoundOTPField({
    super.key,
    this.controller,
    this.labelText = 'OTP',
    this.hintText = 'Enter 6-digit code',
    this.validator,
    this.onChanged,
    this.enabled = true,
    this.focusNode,
    this.fillColor,
    this.borderColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return RoundTextField(
      controller: controller,
      labelText: labelText,
      hintText: hintText,
      prefixIcon: Icons.lock_clock_outlined,
      keyboardType: TextInputType.number,
      validator: validator ?? _defaultOTPValidator,
      onChanged: onChanged,
      enabled: enabled,
      focusNode: focusNode,
      fillColor: fillColor,
      borderColor: borderColor,
      borderRadius: borderRadius,
      maxLines: 1,
    );
  }

  String? _defaultOTPValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter the OTP';
    }
    if (value.length != 6) {
      return 'Please enter a valid 6-digit OTP';
    }
    if (!RegExp(r'^\d{6}$').hasMatch(value)) {
      return 'OTP must contain only digits';
    }
    return null;
  }
}
