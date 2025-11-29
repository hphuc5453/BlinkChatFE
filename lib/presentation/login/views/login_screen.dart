import 'package:blink_chat/core/constants/base_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/router_paths.dart';
import '../bloc/login_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Text('Login'),
                BlocConsumer<LoginBloc, LoginState>(
                  listener: (context, state) {
                    if (state.baseStatus == BaseStatus.success) {
                      context.go(RouterPaths.main);
                    }
                  },
                  builder: (context, state) {
                    return Form(
                        child: Column(
                      children: [
                        TextFormField(
                          controller: _emailController,
                          decoration: const InputDecoration(
                            hintText: 'Email',
                          ),
                          onChanged: (value) {
                            context
                                .read<LoginBloc>()
                                .add(LoginEmailChanged(value));
                          },
                        ),
                        TextFormField(
                          controller: _passwordController,
                          decoration:
                              const InputDecoration(hintText: 'Password'),
                          onChanged: (value) {
                            context
                                .read<LoginBloc>()
                                .add(LoginPasswordChanged(value));
                          },
                        ),
                        ElevatedButton(
                          onPressed: () {
                            context
                                .read<LoginBloc>()
                                .add(const LoginSubmitted());
                          },
                          child: Text('Login'),
                        ),
                        ElevatedButton(
                          onPressed: () {},
                          child: Text('Register'),
                        )
                      ],
                    ));
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
