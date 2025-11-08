import 'package:http/http.dart' as http;
import 'dart:convert';
import '../model/user_model.dart';

class UserRepository {
  Future<List<UserModel>> fetchUsers() async {
    final response = await http.get(Uri.parse('https://reqres.in/api/users?page=1'));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final List users = jsonData['data'];
      return users.map((e) => UserModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }
}
