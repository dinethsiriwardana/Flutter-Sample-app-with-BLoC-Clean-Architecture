import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../shared/utils/responsive_utils.dart';
import '../bloc/auth_bloc/auth_bloc.dart';
import '../bloc/login_bloc/login_bloc.dart';

enum MobileAuthMode { login, register }

enum MobileAuthStep { phoneInput, otpInput }

class MobileAuthForm extends StatefulWidget {
  final MobileAuthMode mode;

  const MobileAuthForm({super.key, required this.mode});

  @override
  State<MobileAuthForm> createState() => _MobileAuthFormState();
}

class _MobileAuthFormState extends State<MobileAuthForm> {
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
          // Default to Sri Lankan format if no country code provided
          phoneNumber = '+94$phoneNumber';
        }

        debugPrint('Sending OTP to: $phoneNumber');

        if (widget.mode == MobileAuthMode.login) {
          context.read<LoginBloc>().add(
            LoginPhonePressed(phoneNumber: phoneNumber),
          );
        } else {
          context.read<AuthBloc>().add(
            AuthPhoneSignInRequested(phoneNumber: phoneNumber),
          );
        }
      }
    } catch (e) {
      // TODO: Handle error
    }
  }

  void _verifyOTP() {
    if (_otpFormKey.currentState!.validate()) {
      if (widget.mode == MobileAuthMode.login) {
        context.read<LoginBloc>().add(
          LoginPhoneOTPVerified(
            verificationId: _verificationId,
            smsCode: _otpController.text.trim(),
          ),
        );
      } else {
        context.read<AuthBloc>().add(
          AuthPhoneOTPVerified(
            verificationId: _verificationId,
            smsCode: _otpController.text.trim(),
          ),
        );
      }
    }
  }

  void _resendOTP() {
    if (_phoneController.text.isNotEmpty) {
      String phoneNumber = _phoneController.text.trim();

      // Ensure phone number has country code
      if (!phoneNumber.startsWith('+')) {
        phoneNumber = '+94$phoneNumber';
      }

      if (widget.mode == MobileAuthMode.login) {
        context.read<LoginBloc>().add(
          LoginPhonePressed(phoneNumber: phoneNumber),
        );
      } else {
        context.read<AuthBloc>().add(
          AuthPhoneSignInRequested(phoneNumber: phoneNumber),
        );
      }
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
    if (widget.mode == MobileAuthMode.login) {
      return MultiBlocListener(
        listeners: [
          BlocListener<LoginBloc, LoginState>(
            listener: (context, state) {
              if (state is LoginPhoneCodeSent) {
                setState(() {
                  _currentStep = MobileAuthStep.otpInput;
                  _verificationId = state.verificationId;
                });
              } else if (state is LoginSuccess) {
                // Navigation is handled by parent widget
              }
            },
          ),
        ],
        child: _currentStep == MobileAuthStep.phoneInput
            ? _buildPhoneInputForm()
            : _buildOTPInputForm(),
      );
    } else {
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
  }

  Widget _buildPhoneInputForm() {
    return Form(
      key: _phoneFormKey,
      child: Column(
        children: [
          RoundPhoneField(
            controller: _phoneController,
            hintText: 'Enter phone number (e.g., +94768808901)',
            fillColor: Colors.white.withAlpha(0),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your phone number';
              }

              // Remove any + signs for length validation
              final cleanValue = value.replaceAll('+', '');

              if (cleanValue.length < 10) {
                return 'Please enter a valid phone number with country code';
              }

              if (cleanValue.length > 15) {
                return 'Phone number is too long';
              }

              // Check for valid Sri Lankan format
              if (cleanValue.startsWith('94') && cleanValue.length == 11) {
                return null; // Valid Sri Lankan number
              }

              // Check for international format
              if (cleanValue.length >= 10 && cleanValue.length <= 15) {
                return null; // Valid international number
              }

              return 'Please enter a valid 10-digit phone number or include country code (+94 for Sri Lanka)';
            },
          ),
          SizedBox(height: context.spacing24),

          widget.mode == MobileAuthMode.login
              ? BlocBuilder<LoginBloc, LoginState>(
                  builder: (context, state) {
                    final isLoading = state is LoginLoading;

                    return RoundLoadingButton(
                      text: 'Send OTP',
                      width: double.infinity,
                      onPressed: _sendOTP,
                      isLoading: isLoading,
                      type: RoundButtonType.primary,
                      size: RoundButtonSize.medium,
                      icon: Icons.sms,
                    );
                  },
                )
              : BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    final isLoading = state is AuthLoading;

                    return RoundLoadingButton(
                      text: 'Send OTP',
                      width: double.infinity,
                      onPressed: _sendOTP,
                      isLoading: isLoading,
                      type: RoundButtonType.primary,
                      size: RoundButtonSize.medium,
                      icon: Icons.sms,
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
                : '+94${_phoneController.text}',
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

          widget.mode == MobileAuthMode.login
              ? BlocBuilder<LoginBloc, LoginState>(
                  builder: (context, state) {
                    final isLoading = state is LoginLoading;

                    return RoundLoadingButton(
                      text: 'Sign In',
                      width: double.infinity,
                      onPressed: _verifyOTP,
                      isLoading: isLoading,
                      type: RoundButtonType.primary,
                      size: RoundButtonSize.medium,
                      icon: Icons.login,
                    );
                  },
                )
              : BlocBuilder<AuthBloc, AuthState>(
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
