import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:Sample_mobile/presentation/home/pages/home_page.dart';
import 'presentation/auth/bloc/auth_bloc/auth_bloc.dart';
import 'presentation/router.dart';
import 'presentation/theme/bloc/theme_bloc.dart';
import 'core/localization/localization_helper.dart';
import 'injection.dart' as di;

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Firebase Auth BLoC for comprehensive auth management
        BlocProvider(
          create: (context) => di.sl<AuthBloc>()..add(AuthStarted()),
          lazy: false,
        ),

        BlocProvider(create: (context) => ThemeBloc()),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          return BlocBuilder<AuthBloc, AuthState>(
            builder: (context, authState) {
              // Show loading screen while checking authentication

              log('Auth state: $authState');
              if (authState is AuthLoading || authState is AuthInitial) {
                return CircularProgressIndicator();
              } else if (authState is AuthAuthenticated) {
                return AppRouter.createApp(
                  isAuthenticated: true,
                  title: 'Sample Mobile',
                  theme: themeState.themeData,
                );
              } else if (authState is AuthUnauthenticated) {
                return AppRouter.createApp(
                  isAuthenticated: false,
                  title: 'Sample Mobile',
                  theme: themeState.themeData,
                );
              }
              return CircularProgressIndicator();
            },
          );
        },
      ),
    );
  }
}
