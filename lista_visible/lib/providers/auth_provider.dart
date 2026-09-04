import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../entities/user.dart';

class AuthNotifier extends Notifier<User?> {
  final List<User> users = [
    User(
      name: 'Tiago',
      email: 'tiago@gmail.com',
      password: 'tiago123',
    ),
    User(
      name: 'Argentina',
      email: 'arg@gmail.com',
      password: 'argentina123',
    ),
  ];

  @override
  User? build() {
    return null;
  }

  bool login(String email, String password) {
    try {
      final user = users.firstWhere(
        (user) =>
            user.email == email &&
            user.password == password,
      );

      state = user;
      return true;
    } catch (e) {
      return false;
    }
  }

  bool register(
    String name,
    String email,
    String password,
  ) {
    final existe = users.any(
      (user) => user.email == email,
    );

    if (existe) {
      return false;
    }

    final nuevoUsuario = User(
      name: name,
      email: email,
      password: password,
    );

    users.add(nuevoUsuario);
    state = nuevoUsuario;

    return true;
  }

  void logout() {
    state = null;
  }
}

final authProvider =
    NotifierProvider<AuthNotifier, User?>(
  AuthNotifier.new,
);