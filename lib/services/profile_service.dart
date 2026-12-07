import 'package:dio/dio.dart';
import 'package:mohamedateto_flutter_trail_a/models/profile_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileService {
  static Dio dio = Dio();

  static Future<void> UpdateProfile({
    required String name,
    required String email,
    required String phone,
  }) async {
    final Response response = await dio.put(
      "https://notesapiapp.runasp.net/api/Profile",
    );
  }

  static Future<ProfileModel> getProfile() async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? name = pref.getString("name");
      String? email = pref.getString("email");
      String? phone = pref.getString("phone");
      String? token = pref.getString("token");

      final Response response = await dio.get(
        "https://notesapiapp.runasp.net/api/Profile",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      return ProfileModel(
        name: name.toString(),
        email: email.toString(),
        phone: phone.toString(),
      );
    } on DioException catch (e) {
      throw Exception(e.toString());
    } catch (error) {
      throw Exception(error.toString());
    }
  }
}
