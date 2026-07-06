import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../entities/user.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final List<User> users = [
    User(email: 'tiago@gmail.com', password: 'tiago123'), 
    User(email: 'arg@gmail.com', password: 'argentina123'),
    User(email: 'br@gmail.com', password: 'brasil123'),
    User(email: 'ch@gmail.com', password: 'chile123'),
    User(email: 'py@gmail.com', password: 'paraguay123'),
    User(email: 'uy@gmail.com', password: 'uruguay123'),
    User(email: 'bo@gmail.com', password: 'bolivia123'),
    User(email: 'ec@gmail.com', password: 'ecuador123'),
    User(email: 'co@gmail.com', password: 'colombia123'),
    User(email: 'vn@gmail.com', password: 'venezuela123'),
    User(email: 'pe@gmail.com', password: 'peru123'),
    User(email: 'gy@gmail.com', password: 'guyana123'),
    User(email: 'su@gmail.com', password: 'surinam123'),
  ];

  void login() {
    String email = emailController.text;
    String password = passwordController.text;

    bool existe = users.any(
      (user) => user.email == email && user.password == password
    );

    if (existe) {
      context.go('/home');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Datos incorrectos')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Text(
                'Bienvenido',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 30),

              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Contraseña',
                  prefixIcon: Icon(Icons.lock),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: login,
                  child: const Text('Ingresar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
