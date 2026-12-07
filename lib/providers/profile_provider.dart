import 'package:flutter/material.dart';
import 'package:mohamedateto_flutter_trail_a/models/profile_model.dart';
import 'package:mohamedateto_flutter_trail_a/services/profile_service.dart';

class ProfileProvider extends ChangeNotifier {
  ProfileModel? profile;

  Future<void> getProfile() async {
    profile = await ProfileService.getProfile();
    notifyListeners();
  }

  Future<void> UpdateProfile({
    required String name,
    required String email,
    required String phone,
  }) async {
    await ProfileService.UpdateProfile(name: name, email: email, phone: phone);
    notifyListeners();
  }
}
