import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../../shared/theme/colors.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../shared/utils/responsive_utils.dart';
import '../bloc/register_bloc/register_bloc.dart';
import '../bloc/auth_bloc/auth_bloc.dart';
import '../widgets/social_sign_in_buttons.dart';
import '../widgets/email_register_form.dart';
import '../widgets/mobile_auth_form.dart';
import '../../../injection.dart' as di;

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  String _selectedRegisterMethod = 'email'; // 'email' or 'phone'

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: context.read<RegisterBloc>()),
        BlocProvider(create: (context) => di.sl<AuthBloc>()),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<RegisterBloc, RegisterState>(
            listener: (context, state) {
              if (state is RegisterFailure) {
                CustomSnackBar.show(
                  context,
                  message: state.message,
                  type: SnackBarType.error,
                );
              } else if (state is RegisterSuccess) {
                CustomSnackBar.show(
                  context,
                  message: 'Account created successfully!',
                  type: SnackBarType.success,
                );
                Navigator.of(context).pushReplacementNamed('/home');
              }
            },
          ),
          BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthError) {
                CustomSnackBar.show(
                  context,
                  message: state.message,
                  type: SnackBarType.error,
                );
              } else if (state is AuthAuthenticated) {
                CustomSnackBar.show(
                  context,
                  message: 'Account created successfully!',
                  type: SnackBarType.success,
                );
                Navigator.of(context).pushReplacementNamed('/home');
              }
            },
          ),
        ],
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/imgs/background/bg-circle.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: ResponsiveScaledBox(
            width: context.containerWidthBase,
            child: Padding(
              padding: EdgeInsets.all(
                context.responsive(mobile: 24.0, tablet: 32.0, desktop: 48.0),
              ),
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: Container(
                  constraints: BoxConstraints(
                    minHeight:
                        MediaQuery.of(context).size.height -
                        MediaQuery.of(context).viewInsets.bottom,
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: context.responsive(
                      mobile: 24.0,
                      tablet: 32.0,
                      desktop: 48.0,
                    ),
                    vertical: 60,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Welcome Section
                      Column(
                        children: [
                          Text(
                            'Create Account',
                            style: TextStyle(
                              fontSize: context.fontSizeTitle,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: context.spacing8),
                          Text(
                            'Join us and get started',
                            style: TextStyle(
                              fontSize: context.fontSizeBase,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: context.spacing32),

                      // Social Sign-Up Options
                      BlocBuilder<AuthBloc, AuthState>(
                        builder: (context, authState) {
                          final isAuthLoading = authState is AuthLoading;

                          return SignInOptions(
                            onGoogleSignIn: () {
                              context.read<AuthBloc>().add(
                                AuthGoogleSignInRequested(),
                              );
                            },
                            onAppleSignIn: () {
                              context.read<AuthBloc>().add(
                                AuthAppleSignInRequested(),
                              );
                            },
                            onPhoneSignIn: () {
                              CustomSnackBar.show(
                                context,
                                message: 'Phone sign-up coming soon!',
                                type: SnackBarType.info,
                              );
                            },
                            isGoogleLoading: isAuthLoading,
                            isAppleLoading: isAuthLoading,
                            isPhoneLoading: false,
                          );
                        },
                      ),

                      // Divider
                      SizedBox(height: context.spacing24),
                      Row(
                        children: [
                          Expanded(child: Divider(color: AppColors.textHint)),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.spacing16,
                            ),
                            child: Text(
                              'or',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: context.fontSizeSmall,
                              ),
                            ),
                          ),
                          Expanded(child: Divider(color: AppColors.textHint)),
                        ],
                      ),
                      SizedBox(height: context.spacing24),

                      // Register Method Selection
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.textHint.withOpacity(0.3),
                          ),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _selectedRegisterMethod,
                            isExpanded: true,
                            icon: Icon(
                              Icons.arrow_drop_down,
                              color: AppColors.textPrimary,
                            ),
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: context.fontSizeBase,
                            ),
                            dropdownColor: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            items: const [
                              DropdownMenuItem(
                                value: 'email',
                                child: Text('Sign up with Email'),
                              ),
                              DropdownMenuItem(
                                value: 'phone',
                                child: Text('Sign up with Phone'),
                              ),
                            ],
                            onChanged: (value) {
                              if (value != null) {
                                setState(() {
                                  _selectedRegisterMethod = value;
                                });
                              }
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: context.spacing24),

                      // Email/Phone Form
                      if (_selectedRegisterMethod == 'email')
                        EmailRegisterForm()
                      else
                        MobileAuthForm(mode: MobileAuthMode.register),

                      SizedBox(height: context.spacing32),

                      // Bottom Actions
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Already have an account? ',
                                style: TextStyle(
                                  fontSize: context.fontSizeSmall,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              RoundButton.text(
                                text: 'Sign In',
                                size: RoundButtonSize.small,
                                onPressed: () {
                                  Navigator.of(
                                    context,
                                  ).pushReplacementNamed('/login');
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
