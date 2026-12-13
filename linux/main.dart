import 'package:flutter/material.dart';
import '../lib/models/user.dart';
import '../lib/views/login_page.dart';
import '../lib/views/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  User? _loggedInUser; // Variable bach n3rfo wach dkhel wla la

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TP Flutter',
      theme: ThemeData(primarySwatch: Colors.blue),

      // Ila _loggedInUser null, kayban lih LoginPage. Ila kayn, kayban lih HomePage.
      home: _loggedInUser == null
          ? LoginPage(
        onLogin: (user) {
          setState(() {
            _loggedInUser = user; // Mnin ydkhel, kan7etto hna bach tbedel l'page
          });
        },
      )
          : HomePage(
        currentUser: _loggedInUser!,
      ),
    );
  }
}

// Had l'classe ghir bach Logout y9der yrje3 l'LoginPage
// 7itach f HomePage ma3ndnach l'Callback dyal _loggedInUser
class LoginPageWrapper extends StatelessWidget {
  const LoginPageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // Had l'wrapper ghir kay3awd ydir restart l'app bach tmchi l'Login
    return const MyApp();
  }
}