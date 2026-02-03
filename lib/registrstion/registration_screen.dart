import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:untitled/registrstion/register_bloc.dart';
import 'package:untitled/utils/field_decoration.dart';
import 'package:untitled/widgets/AppElevatedButton.dart';

class RegisterScreen extends StatelessWidget {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterBloc(),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {},
          ),
        ),
        body: BlocConsumer<RegisterBloc, RegisterState>(
          listener: (context, state) {
            if (state is RegisterSuccess) {
              GoRouter.of(context).go('/login');
            } else if (state is RegisterFailure) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(state.error)));
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 30),
                        Text(
                          'Hello! Register to get \nstarted',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: usernameController,
                          decoration: fieldDecoration('Username'),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          style: textStyle(),
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          decoration: fieldDecoration('Email'),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: passwordController,
                          style: textStyle(),
                          obscureText: true,
                          decoration: fieldDecoration('Password'),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: confirmPasswordController,
                          style: textStyle(),
                          obscureText: true,
                          decoration: fieldDecoration('Confirm password'),
                        ),
                        const SizedBox(height: 20),
                        if (state is RegisterLoading)
                          const Center(child: CircularProgressIndicator()),
                        if (state is! RegisterLoading)
                          SizedBox(
                            width: double.infinity,
                            child: AppElevationButton(
                              onClick: () {
                                final username = usernameController.text;
                                final email = emailController.text;
                                final password = passwordController.text;
                                final confirmPassword =
                                    confirmPasswordController.text;
                                BlocProvider.of<RegisterBloc>(context).add(
                                    SubmitRegisterEvent(username, email,
                                        password, confirmPassword));
                              },
                              text: 'Register',
                            ),
                          ),
                        const SizedBox(height: 20),
                        const Center(child: Text('Or')),
                        const SizedBox(height: 10),
                        Center(
                          child: TextButton(
                            onPressed: () {},
                            child: Text("Already have an account? Login",
                                style: TextStyle(
                                  color: Theme.of(context).primaryColor,
                                )),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
