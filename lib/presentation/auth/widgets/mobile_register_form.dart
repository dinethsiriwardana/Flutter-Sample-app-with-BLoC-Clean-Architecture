import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../shared/utils/responsive_utils.dart';
import '../bloc/auth_bloc/auth_bloc.dart';

enum MobileRegisterStep { phoneInput, otpInput }

class MobileRegisterForm extends StatefulWidget {
  const MobileRegisterForm({super.key});

  @override
  State<MobileRegisterForm> createState() => _MobileRegisterFormState();
}

class _MobileRegisterFormState extends State<MobileRegisterForm> {
  final _phoneFormKey = GlobalKey<FormState>();
  final _otpFormKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();

  MobileRegisterStep _currentStep = MobileRegisterStep.phoneInput;
  String _verificationId = '';

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _sendOTP() {
    if (_phoneFormKey.currentState!.validate()) {
      String phoneNumber = _phoneController.text.trim();

      // Ensure phone number has country code
      if (!phoneNumber.startsWith('+')) {
        // Default to Sri Lankan format if no country code provided
        phoneNumber = '+94$phoneNumber';
      }

      debugPrint('Sending OTP to: $phoneNumber');

      context.read<AuthBloc>().add(
        AuthPhoneSignInRequested(phoneNumber: phoneNumber),
      );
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
      _currentStep = MobileRegisterStep.phoneInput;
      _otpController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthPhoneCodeSent) {
          setState(() {
            _currentStep = MobileRegisterStep.otpInput;
            _verificationId = state.verificationId;
          });
        } else if (state is AuthAuthenticated) {
          // Navigation is handled by parent widget
        }
      },
      child: _currentStep == MobileRegisterStep.phoneInput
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
            fillColor: Colors.white.withAlpha(0),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your phone number';
              }
              if (value.length < 10) {
                return 'Please enter a valid phone number';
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
            '+${_phoneController.text}',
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
                text: 'Create Account',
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
