import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive_flutter/hive_flutter.dart';
import '../utils/constants.dart';

class ApiService {
  final authBox = Hive.box('authBox');
// ========================register ===================
  Future<bool> register(String name, String email, String password) async {
    final res = await http.post(Uri.parse('$baseUrl/register'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({'full_name': name, 'email': email, 'password': password}));

    return res.statusCode == 200;
  }

  Future<bool> login(String email, String password) async {
    final res = await http.post(Uri.parse('$baseUrl/login'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({'email': email, 'password': password}));

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      await authBox.put('token', data['token']); // store token in Hive
      return true;
    }
    return false;
  }

  Future<Map<String, dynamic>?> getProfile() async {
    String? token = authBox.get('token');
    final res = await http.get(Uri.parse('$baseUrl/profile'),
        headers: {"Authorization": token ?? ''});

    if (res.statusCode == 200) return jsonDecode(res.body);
    return null;
  }

  Future<void> logout() async {
    await authBox.delete('token'); // remove token
  }

  Future<String?> getToken() async {
    return authBox.get('token');
  }

  //============================ gagest ============================

// Get user gadgets
  Future<List<dynamic>> getUserGadgets() async {
    String? token = authBox.get('token');
    final res = await http.get(
        Uri.parse('$baseUrl2/'),
        headers: {"Authorization": "Bearer ${token ?? ''}"}
    );

    if (res.statusCode == 200) {
      return jsonDecode(res.body)['gadgets'];
    } else {
      return [];
    }
  }

// Add a new gadget
  Future<bool> addGadget(String name, String type) async {
    String? token = authBox.get('token');
    final res = await http.post(
      Uri.parse('$baseUrl2/add'),
      headers: {
        "Authorization": "Bearer ${token ?? ''}",
        "Content-Type": "application/json"
      },
      body: jsonEncode({'gadget_name': name, 'gadget_type': type}),
    );
    return res.statusCode == 200;
  }

// Update a gadget
  Future<bool> updateGadget(int id, String name, String type) async {
    String? token = authBox.get('token');
    final res = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {
        "Authorization": "Bearer ${token ?? ''}",
        "Content-Type": "application/json"
      },
      body: jsonEncode({'gadget_name': name, 'gadget_type': type}),
    );
    return res.statusCode == 200;
  }

// Delete a gadget
  Future<bool> deleteGadget(int id) async {
    String? token = authBox.get('token');
    final res = await http.delete(
      Uri.parse('$baseUrl2/$id'),
      headers: {"Authorization": "Bearer ${token ?? ''}"},
    );
    return res.statusCode == 200;
  }

// Delete all gadgets for a user
  Future<bool> deleteAllGadgets() async {
    String? token = authBox.get('token');
    final res = await http.delete(
      Uri.parse('$baseUrl//delete-all'),
      headers: {"Authorization": "Bearer ${token ?? ''}"},
    );
    return res.statusCode == 200;
  }










}
