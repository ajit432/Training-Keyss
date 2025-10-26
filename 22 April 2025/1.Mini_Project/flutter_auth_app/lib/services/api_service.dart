import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // static const String baseUrl = 'http://10.0.2.2:3000'; // Android emulator localhost
  static const String baseUrl = 'http://localhost:3000';

  // =========================== Register End Point ===============================================
  static Future<Map<String, dynamic>> register(String name, String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'full_name': name, 'email': email, 'password': password}),
    );

    if (response.statusCode == 201) {
      return {'status': true, 'message': 'Registered successfully'};
    } else {
      return {'status': false, 'message': jsonDecode(response.body)['message']};
    }
  }


  // ====================== login End Point=========================

  static Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );


    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print("-----------------------");
      print(response.body);
      return {'status': true, 'token': data['token']};
    } else {
      return {'status': false, 'message': jsonDecode(response.body)['message']};
    }

  }




  // ====================== get Profile End Point=========================
  static Future<Map<String, dynamic>> getProfile(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/profile'),
      headers: {'Authorization': token},
    );

    if (response.statusCode == 200) {
      return {'status': true, 'data': jsonDecode(response.body)};
    } else {
      return {'status': false};
    }
  }
}
