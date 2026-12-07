import 'package:dio/dio.dart';
import 'package:mohamedateto_flutter_trail_a/models/register_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterServices {
  static Dio dio = Dio();

  static Future<RegisterModel> SignUp({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      final Response response = await dio.post(
        "https://notesapiapp.runasp.net/api/Auth/register",
        data: {
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
        },
      );
      return RegisterModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.toString());
    } catch (error) {
      throw Exception(error.toString());
    }
  }

  static Future<RegisterModel> Login({
    required String email,
    required String password,
  }) async {
    try {
      final Response response = await dio.post(
        "https://notesapiapp.runasp.net/api/Auth/login",
        data: {"email": email, "password": password},
      );
      RegisterModel model = RegisterModel.fromJson(response.data);
      if (model.status) {
        SharedPreferences pref = await SharedPreferences.getInstance();
        pref.setString("token", model.data!["token"]);
        pref.setString("name", model.data!["user"]["name"]);
        pref.setString("email", model.data!["user"]["email"]);
        pref.setString("phone", model.data!["user"]["phone"]);
      }
      return model;
    } on DioException catch (e) {
      throw Exception(e.toString());
    } catch (error) {
      throw Exception(error.toString());
    }
  }
}
