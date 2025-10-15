import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../shared/utils/responsive_utils.dart';
import '../bloc/auth_bloc/auth_bloc.dart';

enum MobileAuthStep { phoneInput, otpInput }

class MobileLoginForm extends StatefulWidget {
  const MobileLoginForm({super.key});

  @override
  State<MobileLoginForm> createState() => _MobileLoginFormState();
}

class _MobileLoginFormState extends State<MobileLoginForm> {
  final _phoneFormKey = GlobalKey<FormState>();
  final _otpFormKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();

  MobileAuthStep _currentStep = MobileAuthStep.phoneInput;
  String _verificationId = '';

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _sendOTP() {
    try {
      if (_phoneFormKey.currentState!.validate()) {
        String phoneNumber = _phoneController.text.trim();

        // Ensure phone number has country code
        if (!phoneNumber.startsWith('+')) {
          // Default to US country code if not provided
          phoneNumber = '+1$phoneNumber';
        }

        // Add debug logging
        debugPrint('Sending OTP to: $phoneNumber');

        context.read<AuthBloc>().add(
          AuthPhoneSignInRequested(phoneNumber: phoneNumber),
        );
      }
    } on Exception catch (e) {
      log('Error sending OTP: ${e.toString()}');
    }
  }

  void _verifyOTP() {
    if (_otpFormKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
        AuthPhoneOTPVerified(
          verificationId: _verificationId,
          smsCode: _otpController.text.trim(),
        ),
      );
    }
  }

  void _resendOTP() {
    if (_phoneController.text.isNotEmpty) {
      final phoneNumber = '+${_phoneController.text.trim()}';
      context.read<AuthBloc>().add(
        AuthPhoneSignInRequested(phoneNumber: phoneNumber),
      );
    }
  }

  void _goBackToPhoneInput() {
    setState(() {
      _currentStep = MobileAuthStep.phoneInput;
      _otpController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthPhoneCodeSent) {
          setState(() {
            _currentStep = MobileAuthStep.otpInput;
            _verificationId = state.verificationId;
          });
        } else if (state is AuthAuthenticated) {
          // Navigation is handled by parent widget
        }
      },
      child: _currentStep == MobileAuthStep.phoneInput
          ? _buildPhoneInputForm()
          : _buildOTPInputForm(),
    );
  }

  Widget _buildPhoneInputForm() {
    return Form(
      key: _phoneFormKey,
      child: Column(
        children: [
          RoundPhoneField(
            controller: _phoneController,
            hintText: 'e.g. +94768808901 (Sri Lanka) or +1234567890 (US)',
            fillColor: Colors.white.withAlpha(0),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your phone number';
              }

              // Remove any non-digit characters except +
              final cleanNumber = value.replaceAll(RegExp(r'[^\d+]'), '');

              if (cleanNumber.startsWith('+')) {
                // Check for valid international format
                if (cleanNumber.length < 8) {
                  return 'Please enter a valid phone number with country code';
                }

                // Specific validation for Sri Lankan numbers (+94)
                if (cleanNumber.startsWith('+94')) {
                  if (cleanNumber.length != 12) {
                    // +94 + 9 digits = 12 total
                    return 'Sri Lankan numbers should be 9 digits after +94';
                  }
                }
                // For other countries, ensure reasonable length
                else if (cleanNumber.length > 15) {
                  return 'Phone number is too long';
                }
              } else {
                // If no +, assume US and check for 10 digits
                if (cleanNumber.length < 10) {
                  return 'Please enter a valid 10-digit phone number or include country code (+94 for Sri Lanka)';
                }
                if (cleanNumber.length > 11) {
                  return 'Phone number is too long';
                }
              }

              return null;
            },
          ),
          SizedBox(height: context.spacing24),

          BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              final isLoading = state is AuthLoading;

              return RoundLoadingButton(
                text: 'Send OTP',
                width: double.infinity,
                onPressed: _sendOTP,
                isLoading: isLoading,
                type: RoundButtonType.primary,
                size: RoundButtonSize.medium,
                icon: Icons.send,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildOTPInputForm() {
    return Form(
      key: _otpFormKey,
      child: Column(
        children: [
          Text(
            'Enter the 6-digit code sent to',
            style: TextStyle(
              fontSize: context.fontSizeBase,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: context.spacing8),
          Text(
            _phoneController.text.startsWith('+')
                ? _phoneController.text
                : '+${_phoneController.text}',
            style: TextStyle(
              fontSize: context.fontSizeBase,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: context.spacing24),

          RoundOTPField(
            controller: _otpController,
            fillColor: Colors.white.withAlpha(0),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter the OTP';
              }
              if (value.length != 6) {
                return 'Please enter a valid 6-digit OTP';
              }
              return null;
            },
          ),
          SizedBox(height: context.spacing16),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RoundButton.text(
                text: 'Change Number',
                size: RoundButtonSize.small,
                onPressed: _goBackToPhoneInput,
              ),
              RoundButton.text(
                text: 'Resend OTP',
                size: RoundButtonSize.small,
                onPressed: _resendOTP,
              ),
            ],
          ),
          SizedBox(height: context.spacing24),

          BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              final isLoading = state is AuthLoading;

              return RoundLoadingButton(
                text: 'Verify OTP',
                width: double.infinity,
                onPressed: _verifyOTP,
                isLoading: isLoading,
                type: RoundButtonType.primary,
                size: RoundButtonSize.medium,
                icon: Icons.verified,
              );
            },
          ),
        ],
      ),
    );
  }
}
