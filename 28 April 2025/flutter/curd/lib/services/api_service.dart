import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/hive_service.dart';
import '../models/gadget_model.dart';

class ApiService {
  //static const String baseUrl = 'http://localhost:3000/api';// use your localhost or hosted IP
  static const String baseUrl = 'http://127.0.0.1:3000/api';

  // Register
  static Future<bool> register(String full_name, String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'full_name': full_name, 'email': email, 'password': password}),
    );

    return response.statusCode == 201;
  }

  // Login
  static Future<bool> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      await HiveService.saveToken(body['token']);
      return true;
    } else {
      return false;
    }
  }

  // Get all gadgets
  static Future<List<Gadget>> getGadgets() async {
    final token = HiveService.getToken();
    final response = await http.get(
      Uri.parse('$baseUrl/gadgets'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final List gadgetsJson = jsonDecode(response.body)['gadgets'];
      return gadgetsJson.map((e) => Gadget.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load gadgets');
    }
  }

  // Add Gadget
  static Future<bool> addGadget(String name, String brand, String description) async {
    final token = HiveService.getToken();
    final response = await http.post(
      Uri.parse('$baseUrl/gadgets'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'name': name,
        'brand': brand,
        'description': description,
      }),
    );

    return response.statusCode == 200;
  }

  // Delete Gadget
  static Future<bool> deleteGadget(int id) async {
    final token = HiveService.getToken();
    final response = await http.delete(
      Uri.parse('$baseUrl/gadgets/$id'),
      headers: {'Authorization': 'Bearer $token'},
    );

    return response.statusCode == 200;
  }
}
