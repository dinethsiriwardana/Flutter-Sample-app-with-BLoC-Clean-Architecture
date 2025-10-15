import 'package:flutter/material.dart';
import 'dart:io';

class SocialSignInButton extends StatelessWidget {
  final String text;
  final String? iconPath;
  final IconData? icon;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onPressed;
  final bool isLoading;

  const SocialSignInButton({
    super.key,
    required this.text,
    this.iconPath,
    this.icon,
    required this.backgroundColor,
    required this.textColor,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: backgroundColor == Colors.white
                  ? Colors.grey.shade300
                  : Colors.transparent,
            ),
          ),
          elevation: 0,
        ),
        child: isLoading
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(textColor),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20),
                    const SizedBox(width: 12),
                  ],
                  if (iconPath != null) ...[
                    Image.asset(iconPath!, height: 20, width: 20),
                    const SizedBox(width: 12),
                  ],
                  Text(
                    text,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class GoogleSignInButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;

  const GoogleSignInButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SocialSignInButton(
      text: 'Continue with Google',
      icon:
          Icons.g_mobiledata, // You can replace this with a custom Google icon
      backgroundColor: Colors.white,
      textColor: Colors.black87,
      onPressed: onPressed,
      isLoading: isLoading,
    );
  }
}

class AppleSignInButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;

  const AppleSignInButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    // Only show Apple sign-in on iOS
    if (!Platform.isIOS) {
      return const SizedBox.shrink();
    }

    return SocialSignInButton(
      text: 'Continue with Apple',
      icon: Icons.apple,
      backgroundColor: Colors.black,
      textColor: Colors.white,
      onPressed: onPressed,
      isLoading: isLoading,
    );
  }
}

class PhoneSignInButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;

  const PhoneSignInButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SocialSignInButton(
      text: 'Continue with Phone',
      icon: Icons.phone,
      backgroundColor: Theme.of(context).primaryColor,
      textColor: Colors.white,
      onPressed: onPressed,
      isLoading: isLoading,
    );
  }
}

class SignInOptions extends StatelessWidget {
  final VoidCallback? onGoogleSignIn;
  final VoidCallback? onAppleSignIn;
  final VoidCallback? onPhoneSignIn;
  final bool isGoogleLoading;
  final bool isAppleLoading;
  final bool isPhoneLoading;

  const SignInOptions({
    super.key,
    this.onGoogleSignIn,
    this.onAppleSignIn,
    this.onPhoneSignIn,
    this.isGoogleLoading = false,
    this.isAppleLoading = false,
    this.isPhoneLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (onGoogleSignIn != null) ...[
          GoogleSignInButton(
            onPressed: onGoogleSignIn!,
            isLoading: isGoogleLoading,
          ),
          const SizedBox(height: 12),
        ],
        if (onAppleSignIn != null && Platform.isIOS) ...[
          AppleSignInButton(
            onPressed: onAppleSignIn!,
            isLoading: isAppleLoading,
          ),
          const SizedBox(height: 12),
        ],
        if (onPhoneSignIn != null) ...[
          PhoneSignInButton(
            onPressed: onPhoneSignIn!,
            isLoading: isPhoneLoading,
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}
