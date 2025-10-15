import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../shared/theme/colors.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../shared/utils/responsive_utils.dart';
import '../bloc/login_bloc/login_bloc.dart';
import '../bloc/auth_bloc/auth_bloc.dart';
import '../widgets/social_sign_in_buttons.dart';
import '../widgets/email_login_form.dart';
import '../widgets/mobile_auth_form.dart';
import '../../../injection.dart' as di;

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  String _selectedLoginMethod = 'email'; // 'email' or 'phone'

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: context.read<LoginBloc>()),
        BlocProvider(create: (context) => di.sl<AuthBloc>()),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<LoginBloc, LoginState>(
            listener: (context, state) {
              if (state is LoginFailure) {
                CustomSnackBar.show(
                  context,
                  message: state.message,
                  type: SnackBarType.error,
                );
              } else if (state is LoginSuccess) {
                CustomSnackBar.show(
                  context,
                  message: 'Login successful!',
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
                  message: 'Login successful!',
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
                          'Welcome Back',
                          style: TextStyle(
                            fontSize: context.fontSizeTitle,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: context.spacing8),
                        Text(
                          'Sign in to your account',
                          style: TextStyle(
                            fontSize: context.fontSizeBase,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: context.spacing32),

                    // Social Sign-In Options
                    BlocBuilder<LoginBloc, LoginState>(
                      builder: (context, loginState) {
                        final isLoginLoading = loginState is LoginLoading;

                        return SignInOptions(
                          onGoogleSignIn: () {
                            context.read<LoginBloc>().add(
                              const LoginGooglePressed(),
                            );
                          },
                          onAppleSignIn: () {
                            context.read<LoginBloc>().add(
                              const LoginApplePressed(),
                            );
                          },
                          onPhoneSignIn: () {
                            CustomSnackBar.show(
                              context,
                              message: 'Phone sign-in coming soon!',
                              type: SnackBarType.info,
                            );
                          },
                          isGoogleLoading: isLoginLoading,
                          isAppleLoading: isLoginLoading,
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

                    // Login Method Selection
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
                          value: _selectedLoginMethod,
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
                              child: Text('Sign in with Email'),
                            ),
                            DropdownMenuItem(
                              value: 'phone',
                              child: Text('Sign in with Phone'),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                _selectedLoginMethod = value;
                              });
                            }
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: context.spacing24),

                    // Email/Phone Form
                    if (_selectedLoginMethod == 'email')
                      EmailLoginForm()
                    else
                      MobileAuthForm(mode: MobileAuthMode.login),

                    SizedBox(height: context.spacing32),

                    // Bottom Actions
                    Column(
                      children: [
                        if (_selectedLoginMethod == 'email') ...[
                          RoundButton.text(
                            text: 'Forgot Password?',
                            size: RoundButtonSize.small,
                            onPressed: () {
                              // TODO: Navigate to forgot password page
                            },
                          ),
                          SizedBox(height: context.spacing16),
                        ],

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Don\'t have an account? ',
                              style: TextStyle(
                                fontSize: context.fontSizeSmall,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            RoundButton.text(
                              text: 'Create Account',
                              size: RoundButtonSize.small,
                              onPressed: () {
                                Navigator.of(
                                  context,
                                ).pushReplacementNamed('/register');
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
    );
  }
}
