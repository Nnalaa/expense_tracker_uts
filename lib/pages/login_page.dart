import 'package:flutter/material.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() =>
      _LoginPageState();
}

class _LoginPageState
    extends State<LoginPage> {

  final usernameController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  void login() {
    if (usernameController.text == "admin" &&
        passwordController.text == "12345") {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
          const HomePage(),
        ),
      );

    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Login gagal",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      Colors.blue.shade50,
      body: Center(
        child: Container(
          width: 350,
          padding:
          const EdgeInsets.all(20),
          child: Column(
            mainAxisSize:
            MainAxisSize.min,
            children: [

              Image.asset(
                "assets/logo.png",
                height: 120,
              ),
              const SizedBox(height: 20),

              const Text(
                "Expense Tracker",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              TextField(
                controller:
                usernameController,
                decoration:
                const InputDecoration(
                  labelText:
                  "Username",
                  border:
                  OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller:
                passwordController,
                obscureText: true,
                decoration:
                const InputDecoration(
                  labelText:
                  "Password",
                  border:
                  OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: login,
                  child: const Text(
                    "LOGIN",
                  ),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "admin / 12345",
              )
            ],
          ),
        ),
      ),
    );
  }
}