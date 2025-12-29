import 'package:flutter/material.dart';
import 'package:healmate_app/auth/login_screen.dart';
import 'package:healmate_app/auth/signup_screen.dart';
import 'package:healmate_app/auth/forgot_password.dart';
import 'package:healmate_app/home/home_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HealMate', // Added a title for your app
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2F6F5E), // HealMate green
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2F6F5E),
          foregroundColor: Colors.white,
        ),
      ),

      debugShowCheckedModeBanner: false,



      // These are the defined routes for your pages.
      // Using 'const' is a best practice for performance.
      routes: {
        LoginScreen.routeName: (_) => const LoginScreen(),
        SignupScreen.routeName: (_) => const SignupScreen(),
        "/forgot": (_) => ForgotPassword(),
        "/home": (_) => const HomeScreen(),
      },
      // This correctly starts your app on the login screen.
      initialRoute: LoginScreen.routeName,

    );
  }
}

// The default "MyHomePage" and "_MyHomePageState" have been removed
// because they are no longer needed.
