import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'auth/pages/login_page.dart';
import 'auth/pages/register_page.dart';
import 'home/pages/home_page.dart';

class AppRouter {
  static MaterialApp createApp({
    required bool isAuthenticated,
    required String title,
    required ThemeData theme,
  }) {
    return MaterialApp(
      title: title,
      theme: theme,
      // Temporarily use minimal localization to isolate the issue
      localizationsDelegates: [
        // AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en', 'US')],
      initialRoute: isAuthenticated ? '/home' : '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const HomePage(),
      },
      onUnknownRoute: (settings) {
        // Fallback route if navigation fails
        return MaterialPageRoute(
          builder: (context) =>
              isAuthenticated ? const HomePage() : const LoginPage(),
        );
      },
      builder: (context, child) => ResponsiveBreakpoints(
        breakpoints: const [
          Breakpoint(start: 0, end: 450, name: MOBILE),
          Breakpoint(start: 451, end: 800, name: TABLET),
          Breakpoint(start: 801, end: 1920, name: DESKTOP),
          Breakpoint(start: 1921, end: double.infinity, name: '4K'),
        ],
        child: child!,
      ),
    );
  }
}
