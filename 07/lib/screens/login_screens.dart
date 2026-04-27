import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controller/user_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final controller = UserController();

  String error = "";

  Future<void> handleLogin() async {
    final success = await controller.login(
      emailController.text,
      passwordController.text,
    );

    if (success) {
      final url = Uri.parse("https://google.com");

      if (await canLaunchUrl(url)) {
        await launchUrl(url);
      }
    } else {
      setState(() {
        error = "Sai email hoặc password";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Password"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: handleLogin,
              child: const Text("Login"),
            ),

            if (error.isNotEmpty)
              Text(error, style: const TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}