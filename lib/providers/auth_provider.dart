import 'package:e_commerce/models/auth_model.dart';
import 'package:e_commerce/services/auth_service.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? model;
  Future<bool> login({required String email, required String password}) async {
    final res = await AuthService.login(email: email, password: password);
    model = res;
    return res.status;
  }

  Future<bool> register({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    final res = await AuthService.register(
      name: name,
      phone: phone,
      email: email,
      password: password,
    );
    model = res;
    return res.status;
  }
}
