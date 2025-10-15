import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/register_bloc/register_bloc.dart';
import '../widgets/register_form.dart';
import '../../../injection.dart' as di;

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => di.sl<RegisterBloc>(),
        child: const RegisterForm(),
      ),
    );
  }
}
