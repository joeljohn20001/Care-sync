import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:untitled/widgets/AppElevatedButton.dart';
import 'package:untitled/widgets/AppOutlineButton.dart';

import 'AuthEvent.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(),
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          return Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircleAvatar(
                      radius: 90,
                      backgroundImage: AssetImage(
                          'assets/images/pills.jpg'), // Replace with your image asset
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Welcome To',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor),
                    ),
                    Text(
                      'CARE SYNC',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 60,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                        style: TextStyle(
                            color: Color(0xFF6D7072),
                            fontSize: 20,
                            fontWeight: FontWeight.normal),
                        textAlign: TextAlign.center,
                        'Your personal assistant for managing your medication schedule.'),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      child: AppElevationButton(
                          onClick: () {
                            context.go('/login');
                          },
                          text: 'Login'),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: AppOutlineButton(
                        onClick: () {
                          context.go('/register');
                        },
                        text: 'Register',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
