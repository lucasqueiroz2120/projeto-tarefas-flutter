import 'package:flutter/material.dart';

import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  final List<UserModel> _users = [
    UserModel(
      name: 'Usuário Demo',
      email: 'demo@teste.com',
      phone: '(16) 99999-9999',
      password: '123456',
    ),
  ];

  UserModel? _loggedUser;

  UserModel? get loggedUser => _loggedUser;
  List<UserModel> get users => List.unmodifiable(_users);

  bool isValidEmail(String email) {
    return RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);
  }

  String? register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
  }) {
    if (name.trim().isEmpty ||
        email.trim().isEmpty ||
        phone.trim().isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      return 'Preencha todos os campos obrigatórios.';
    }

    if (!isValidEmail(email.trim())) {
      return 'Informe um e-mail válido.';
    }

    if (password != confirmPassword) {
      return 'As senhas não coincidem.';
    }

    final exists = _users.any(
      (user) => user.email.toLowerCase() == email.trim().toLowerCase(),
    );

    if (exists) {
      return 'Já existe um usuário cadastrado com esse e-mail.';
    }

    final user = UserModel(
      name: name.trim(),
      email: email.trim(),
      phone: phone.trim(),
      password: password,
    );

    _users.add(user);
    _loggedUser = user;
    notifyListeners();
    return null;
  }

  String? login(String email, String password) {
    if (email.trim().isEmpty || password.isEmpty) {
      return 'Preencha e-mail e senha.';
    }

    if (!isValidEmail(email.trim())) {
      return 'Formato de e-mail inválido.';
    }

    try {
      final user = _users.firstWhere(
        (u) =>
            u.email.toLowerCase() == email.trim().toLowerCase() &&
            u.password == password,
      );

      _loggedUser = user;
      notifyListeners();
      return null;
    } catch (_) {
      return 'Credenciais inválidas.';
    }
  }

  String? forgotPassword(String email) {
    if (email.trim().isEmpty) {
      return 'Informe o e-mail cadastrado.';
    }

    if (!isValidEmail(email.trim())) {
      return 'Informe um e-mail válido.';
    }

    final exists = _users.any(
      (user) => user.email.toLowerCase() == email.trim().toLowerCase(),
    );

    if (!exists) {
      return 'E-mail não encontrado.';
    }

    return null;
  }

  void logout() {
    _loggedUser = null;
    notifyListeners();
  }
}
