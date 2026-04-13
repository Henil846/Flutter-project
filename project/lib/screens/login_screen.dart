import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'register_screen.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  void _handleLogin() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) return;
    setState(() => _isLoading = true);
    String? error = await AuthService().login(_emailController.text.trim(), _passwordController.text.trim());
    setState(() => _isLoading = false);
    if (error != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error), backgroundColor: Colors.red));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.eco, size: 80, color: Colors.green),
              const SizedBox(height: 20),
              const Text("Welcome Back!", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.green)),
              const SizedBox(height: 40),
              TextField(controller: _emailController, decoration: InputDecoration(prefixIcon: const Icon(Icons.email), labelText: "Email", border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)))),
              const SizedBox(height: 20),
              TextField(controller: _passwordController, obscureText: true, decoration: InputDecoration(prefixIcon: const Icon(Icons.lock), labelText: "Password", border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)))),
              const SizedBox(height: 30),
              SizedBox(width: double.infinity, height: 55, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.green), onPressed: _isLoading ? null : _handleLogin, child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text("Log In", style: TextStyle(fontSize: 18, color: Colors.white)))),
              TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterPage())), child: const Text("Create Account"))
            ],
          ),
        ),
      ),
    );
  }
}