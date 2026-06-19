import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class TaskService {

  static const String baseUrl =
      "http://192.168.1.8:8080";

  Future<void> createTask({
    required String title,
    required String description,
    required String category,
    required int priority,
  }) async {

    final prefs =
    await SharedPreferences.getInstance();

    final token =
    prefs.getString("token");

    await http.post(
      Uri.parse("$baseUrl/tasks"),
      headers: {
        "Content-Type":
        "application/json",
        "Authorization":
        "Bearer $token",
      },
      body: jsonEncode({
        "title": title,
        "description": description,
        "category":category,
        "priority":priority
      }),
    );
  }
  Future<void> deleteTask(String id) async {
    final prefs =
    await SharedPreferences.getInstance();

    final token =
    prefs.getString("token");

    await http.delete(
      Uri.parse("$baseUrl/tasks/$id"),
      headers: {
        "Authorization": "Bearer $token",
      },
    );
  }
  Future<void> updateTask({
    required String id,
    required String title,
    required String description,
    required bool completed,
  }) async {

    final prefs =
    await SharedPreferences.getInstance();
    final token =
    prefs.getString("token");

    await http.put(
      Uri.parse("$baseUrl/tasks/$id"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "title": title,
        "description": description,
        "completed": completed,
      }),
    );
  }
  Future<List<dynamic>> getTasks() async {

    final prefs = await SharedPreferences.getInstance();

    final token = prefs.getString("token");

    print("TOKEN USED = $token");

    final response = await http.get(
      Uri.parse("$baseUrl/tasks"),
      headers: {
        "Authorization": "Bearer $token",
      },
    );

    print("STATUS = ${response.statusCode}");
    print("BODY = ${response.body}");

    return jsonDecode(response.body);
  }
}