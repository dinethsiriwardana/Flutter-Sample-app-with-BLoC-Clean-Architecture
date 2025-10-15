import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../utils/responsive_utils.dart';

enum RoundButtonType {
  primary,
  secondary,
  outline,
  text,
  danger,
  success,
  warning,
}

enum RoundButtonSize { small, medium, large }

class RoundButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final RoundButtonType type;
  final RoundButtonSize size;
  final IconData? icon;
  final bool isLoading;
  final bool enabled;
  final double? width;
  final double? borderRadius;
  final EdgeInsets? padding;
  final Widget? child;

  const RoundButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = RoundButtonType.primary,
    this.size = RoundButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.enabled = true,
    this.width,
    this.borderRadius,
    this.padding,
    this.child,
  });

  const RoundButton.primary({
    super.key,
    required this.text,
    this.onPressed,
    this.size = RoundButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.enabled = true,
    this.width,
    this.borderRadius,
    this.padding,
    this.child,
  }) : type = RoundButtonType.primary;

  const RoundButton.secondary({
    super.key,
    required this.text,
    this.onPressed,
    this.size = RoundButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.enabled = true,
    this.width,
    this.borderRadius,
    this.padding,
    this.child,
  }) : type = RoundButtonType.secondary;

  const RoundButton.outline({
    super.key,
    required this.text,
    this.onPressed,
    this.size = RoundButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.enabled = true,
    this.width,
    this.borderRadius,
    this.padding,
    this.child,
  }) : type = RoundButtonType.outline;

  const RoundButton.text({
    super.key,
    required this.text,
    this.onPressed,
    this.size = RoundButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.enabled = true,
    this.width,
    this.borderRadius,
    this.padding,
    this.child,
  }) : type = RoundButtonType.text;

  const RoundButton.danger({
    super.key,
    required this.text,
    this.onPressed,
    this.size = RoundButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.enabled = true,
    this.width,
    this.borderRadius,
    this.padding,
    this.child,
  }) : type = RoundButtonType.danger;

  const RoundButton.success({
    super.key,
    required this.text,
    this.onPressed,
    this.size = RoundButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.enabled = true,
    this.width,
    this.borderRadius,
    this.padding,
    this.child,
  }) : type = RoundButtonType.success;

  const RoundButton.warning({
    super.key,
    required this.text,
    this.onPressed,
    this.size = RoundButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.enabled = true,
    this.width,
    this.borderRadius,
    this.padding,
    this.child,
  }) : type = RoundButtonType.warning;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isDisabled = !enabled || onPressed == null;

    // Get button dimensions based on size
    final buttonHeight = _getButtonHeight(context);
    final fontSize = _getFontSize(context);
    final iconSize = _getIconSize(context);
    final defaultBorderRadius = _getBorderRadius(context);

    // Get colors based on type and theme
    final colors = _getButtonColors(isDark, isDisabled);

    Widget buttonChild;

    if (isLoading) {
      buttonChild = SizedBox(
        height: iconSize * 0.8,
        width: iconSize * 0.8,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(colors.foreground),
        ),
      );
    } else if (child != null) {
      buttonChild = child!;
    } else if (icon != null) {
      buttonChild = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: iconSize, color: colors.foreground),
          SizedBox(width: context.spacing8),
          Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: colors.foreground,
            ),
          ),
        ],
      );
    } else {
      buttonChild = Text(
        text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          color: colors.foreground,
        ),
      );
    }

    final effectivePadding =
        padding ??
        EdgeInsets.symmetric(
          horizontal: context.spacing16,
          vertical: context.spacing12,
        );

    Widget button;

    switch (type) {
      case RoundButtonType.outline:
      case RoundButtonType.text:
        button = OutlinedButton(
          onPressed: isDisabled ? null : onPressed,
          style: OutlinedButton.styleFrom(
            backgroundColor: colors.background,
            foregroundColor: colors.foreground,
            side: type == RoundButtonType.outline
                ? BorderSide(color: colors.border, width: 1.5)
                : BorderSide.none,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                borderRadius ?? defaultBorderRadius,
              ),
            ),
            padding: effectivePadding,
            minimumSize: Size.zero,
            elevation: 0,
            shadowColor: Colors.transparent,
          ),
          child: buttonChild,
        );
        break;
      default:
        button = ElevatedButton(
          onPressed: isDisabled ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: colors.background,
            foregroundColor: colors.foreground,
            disabledBackgroundColor: colors.disabledBackground,
            disabledForegroundColor: colors.disabledForeground,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                borderRadius ?? defaultBorderRadius,
              ),
            ),
            padding: effectivePadding,
            minimumSize: Size.zero,
            elevation: type == RoundButtonType.primary ? 2 : 0,
            shadowColor: Colors.black26,
          ),
          child: buttonChild,
        );
    }

    return SizedBox(width: width, height: buttonHeight, child: button);
  }

  double _getButtonHeight(BuildContext context) {
    switch (size) {
      case RoundButtonSize.small:
        return context.buttonHeightSmall;
      case RoundButtonSize.medium:
        return context.buttonHeightBase;
      case RoundButtonSize.large:
        return context.buttonHeightLarge;
    }
  }

  double _getFontSize(BuildContext context) {
    switch (size) {
      case RoundButtonSize.small:
        return context.fontSizeSmall;
      case RoundButtonSize.medium:
        return context.fontSizeBase;
      case RoundButtonSize.large:
        return context.fontSizeLarge;
    }
  }

  double _getIconSize(BuildContext context) {
    switch (size) {
      case RoundButtonSize.small:
        return context.iconSizeSmall;
      case RoundButtonSize.medium:
        return context.iconSizeBase;
      case RoundButtonSize.large:
        return context.iconSizeLarge;
    }
  }

  double _getBorderRadius(BuildContext context) {
    switch (size) {
      case RoundButtonSize.small:
        return context.spacing12;
      case RoundButtonSize.medium:
        return context.spacing16;
      case RoundButtonSize.large:
        return context.spacing20;
    }
  }

  _ButtonColors _getButtonColors(bool isDark, bool isDisabled) {
    switch (type) {
      case RoundButtonType.primary:
        return _ButtonColors(
          background: isDark
              ? AppColors.darkPrimaryBlue
              : AppColors.primaryBlue,
          foreground: AppColors.white,
          border: Colors.transparent,
          disabledBackground: isDark
              ? AppColors.darkTextHint.withValues(alpha: 0.3)
              : AppColors.textHint.withValues(alpha: 0.3),
          disabledForeground: isDark
              ? AppColors.darkTextHint
              : AppColors.textHint,
        );
      case RoundButtonType.secondary:
        return _ButtonColors(
          background: isDark ? AppColors.darkSurface : AppColors.lightBlue,
          foreground: isDark ? AppColors.darkTextPrimary : AppColors.darkBlue,
          border: Colors.transparent,
          disabledBackground: isDark
              ? AppColors.darkTextHint.withValues(alpha: 0.3)
              : AppColors.textHint.withValues(alpha: 0.3),
          disabledForeground: isDark
              ? AppColors.darkTextHint
              : AppColors.textHint,
        );
      case RoundButtonType.outline:
        return _ButtonColors(
          background: Colors.transparent,
          foreground: isDark
              ? AppColors.darkPrimaryBlue
              : AppColors.primaryBlue,
          border: isDark ? AppColors.darkPrimaryBlue : AppColors.primaryBlue,
          disabledBackground: Colors.transparent,
          disabledForeground: isDark
              ? AppColors.darkTextHint
              : AppColors.textHint,
        );
      case RoundButtonType.text:
        return _ButtonColors(
          background: Colors.transparent,
          foreground: isDark
              ? AppColors.darkPrimaryBlue
              : AppColors.primaryBlue,
          border: Colors.transparent,
          disabledBackground: Colors.transparent,
          disabledForeground: isDark
              ? AppColors.darkTextHint
              : AppColors.textHint,
        );
      case RoundButtonType.danger:
        return _ButtonColors(
          background: AppColors.error,
          foreground: AppColors.white,
          border: Colors.transparent,
          disabledBackground: isDark
              ? AppColors.darkTextHint.withValues(alpha: 0.3)
              : AppColors.textHint.withValues(alpha: 0.3),
          disabledForeground: isDark
              ? AppColors.darkTextHint
              : AppColors.textHint,
        );
      case RoundButtonType.success:
        return _ButtonColors(
          background: AppColors.success,
          foreground: AppColors.white,
          border: Colors.transparent,
          disabledBackground: isDark
              ? AppColors.darkTextHint.withValues(alpha: 0.3)
              : AppColors.textHint.withValues(alpha: 0.3),
          disabledForeground: isDark
              ? AppColors.darkTextHint
              : AppColors.textHint,
        );
      case RoundButtonType.warning:
        return _ButtonColors(
          background: AppColors.warning,
          foreground: AppColors.white,
          border: Colors.transparent,
          disabledBackground: isDark
              ? AppColors.darkTextHint.withValues(alpha: 0.3)
              : AppColors.textHint.withValues(alpha: 0.3),
          disabledForeground: isDark
              ? AppColors.darkTextHint
              : AppColors.textHint,
        );
    }
  }
}

class _ButtonColors {
  final Color background;
  final Color foreground;
  final Color border;
  final Color disabledBackground;
  final Color disabledForeground;

  const _ButtonColors({
    required this.background,
    required this.foreground,
    required this.border,
    required this.disabledBackground,
    required this.disabledForeground,
  });
}

/// A specialized loading button that shows loading state
class RoundLoadingButton extends StatelessWidget {
  final String text;
  final String? loadingText;
  final VoidCallback? onPressed;
  final bool isLoading;
  final RoundButtonType type;
  final RoundButtonSize size;
  final IconData? icon;
  final double? width;

  const RoundLoadingButton({
    super.key,
    required this.text,
    this.loadingText,
    this.onPressed,
    required this.isLoading,
    this.type = RoundButtonType.primary,
    this.size = RoundButtonSize.medium,
    this.icon,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return RoundButton(
      text: isLoading ? (loadingText ?? text) : text,
      onPressed: isLoading ? null : onPressed,
      type: type,
      size: size,
      icon: isLoading ? null : icon,
      isLoading: isLoading,
      width: width,
    );
  }
}

/// A specialized icon button with round styling
class RoundIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final RoundButtonType type;
  final RoundButtonSize size;
  final String? tooltip;
  final double? iconSize;

  const RoundIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.type = RoundButtonType.primary,
    this.size = RoundButtonSize.medium,
    this.tooltip,
    this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    final buttonHeight = _getButtonHeight(context);
    final effectiveIconSize = iconSize ?? _getIconSize(context);

    return SizedBox(
      width: buttonHeight,
      height: buttonHeight,
      child: RoundButton(
        text: '',
        onPressed: onPressed,
        type: type,
        size: size,
        padding: EdgeInsets.zero,
        child: tooltip != null
            ? Tooltip(
                message: tooltip!,
                child: Icon(icon, size: effectiveIconSize),
              )
            : Icon(icon, size: effectiveIconSize),
      ),
    );
  }

  double _getButtonHeight(BuildContext context) {
    switch (size) {
      case RoundButtonSize.small:
        return context.buttonHeightSmall;
      case RoundButtonSize.medium:
        return context.buttonHeightBase;
      case RoundButtonSize.large:
        return context.buttonHeightLarge;
    }
  }

  double _getIconSize(BuildContext context) {
    switch (size) {
      case RoundButtonSize.small:
        return context.iconSizeSmall;
      case RoundButtonSize.medium:
        return context.iconSizeBase;
      case RoundButtonSize.large:
        return context.iconSizeLarge;
    }
  }
}
