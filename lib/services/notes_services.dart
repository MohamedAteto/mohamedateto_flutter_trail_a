import 'package:dio/dio.dart';
import 'package:mohamedateto_flutter_trail_a/models/notes_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotesServices {
  static Dio dio = Dio();

  static Future<NotesList> getNotes() async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? token = pref.getString("token");
      final Response response = await dio.get(
        "https://notesapiapp.runasp.net/api/Notes",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      print(response.data);
      return NotesList.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.toString());
    } catch (error) {
      throw Exception(error.toString());
    }
  }

  static Future<void> addNote({
    required String title,
    required String description,
  }) async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? token = pref.getString("token");
      final Response response = await dio.post(
        "https://notesapiapp.runasp.net/api/Notes",
        data: {"title": title, "description": description},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (e) {
      throw Exception(e.toString());
    } catch (error) {
      throw Exception(error.toString());
    }
  }

  static Future<void> deleteNote({required int id}) async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? token = pref.getString("token");
      final Response response = await dio.delete(
        "https://notesapiapp.runasp.net/api/Notes/$id",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (e) {
      throw Exception(e.toString());
    } catch (error) {
      throw Exception(error.toString());
    }
  }
}
