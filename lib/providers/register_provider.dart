import 'package:flutter/material.dart';
import 'package:mohamedateto_flutter_trail_a/models/register_model.dart';
import 'package:mohamedateto_flutter_trail_a/services/register_services.dart';

class RegisterProvider extends ChangeNotifier {
  RegisterModel? registerModel;

  Future<bool> SignUp({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    registerModel = await RegisterServices.SignUp(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );

    return registerModel!.status;
  }

  Future<bool> Login({required String email, required String password}) async {
    registerModel = await RegisterServices.Login(
      email: email,
      password: password,
    );

    return registerModel!.status;
  }
}
