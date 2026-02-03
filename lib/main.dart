import 'package:alarm/alarm.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:untitled/route/route.dart';
import 'package:untitled/utils/AuthService.dart';
import 'package:untitled/utils/GeminiService.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Alarm.init();
  AuthService authService = AuthService();
  await authService.checkLoginStatus();
  runApp(MyApp(authService: authService));
}

class MyApp extends StatelessWidget {
  final AuthService? authService;
  const MyApp({super.key, required this.authService});
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return MaterialApp.router(
      routerConfig: AppRouter(authService!).router,
      title: 'CARE SYNCS',
      theme: ThemeData(
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.all(Colors.white), // Thumb color
          trackColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const Color(0xFF053472); // Track color when selected
            }
            return Colors.grey; // Track color when not selected
          }),
        ),
        primaryColor: const Color(0xFF053472),
        scaffoldBackgroundColor: Colors.white,
        textTheme: GoogleFonts.robotoMonoTextTheme(textTheme).copyWith(
          bodyMedium: GoogleFonts.roboto(textStyle: textTheme.bodyMedium),
        ),
        useMaterial3: true,
      ),
    );
  }
}

class CareSyncLoginScreen extends StatefulWidget {
  const CareSyncLoginScreen({super.key});

  @override
  _CareSyncLoginScreenState createState() => _CareSyncLoginScreenState();
}

class _CareSyncLoginScreenState extends State<CareSyncLoginScreen> {
  // Controller for text fields
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Validation logic (For simplicity, no real validation here)
  void _login() {
    final email = _emailController.text;
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      // Show error if fields are empty
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter email and password')),
      );
      return;
    }

    // If valid, navigate to another screen or perform the login
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Login successful')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('CARE SYNC'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                const Icon(
                  Icons.local_hospital,
                  size: 100,
                  color: Colors.deepPurple,
                ),
                const SizedBox(height: 20),
                Text(
                  'Welcome to CARE SYNC',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 20),
                // Email field
                TextField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    hintText: 'Enter your email',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    prefixIcon: const Icon(Icons.email),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 20),
                // Password field
                TextField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'Enter your password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    prefixIcon: const Icon(Icons.lock),
                  ),
                  obscureText: true,
                ),
                const SizedBox(height: 20),
                // Login button
                ElevatedButton(
                  onPressed: _login,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        vertical: 16.0, horizontal: 32.0), // Padding adjusted
                    backgroundColor:
                        Colors.deepPurple, // Set button background color
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(8.0), // Rounded corners
                    ),
                  ),
                  child: const Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 18, // Increased font size
                      fontWeight: FontWeight.bold, // Bold font
                      color: Colors.white, // White text for visibility
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Forgot Password link
                TextButton(
                  onPressed: () {
                    // Add your password reset functionality here
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Forgot password?')),
                    );
                  },
                  child: const Text('Forgot Password?'),
                ),
                const SizedBox(height: 20),
                // Signup link (if needed)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account? "),
                    TextButton(
                      onPressed: () {
                        // Add your sign-up logic here
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Sign up clicked')),
                        );
                      },
                      child: const Text('Sign Up'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
