import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String url = "http://192.168.1.8:8080";
  Future<bool> register({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse("$url/register"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );
    return response.statusCode==200;
  }


  Future<String> login({required String email , required String password}) async
  {

    final pref=await SharedPreferences.getInstance();
    print("TOKEN IN STORAGE = ${pref.getString("token")}");
    final response = await http.post(
      Uri.parse("$url/login"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    if(response.statusCode == 200)
    {
      final token = response.body;
      print("TOKEN RECEIVED = $token");

      await pref.setString("token", token);

      return token;
    }

    return "";
  }
}
