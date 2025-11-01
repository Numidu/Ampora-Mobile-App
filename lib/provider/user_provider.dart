import 'dart:convert';

import 'package:electric_app/models/User.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UserProvider with ChangeNotifier {
  List<User> _user = [];
  bool _isloading = false;

  /* List<User> get user (){
    return [..._user]; dot 3nen kiyanne return krnwa kiyla
  }*/
//getter
  List<User> get users => _user;
  bool get isloading => _isloading;

  Future<void> fetchUsers() async {
    _isloading = true;
    notifyListeners();

    final url = Uri.parse('http://10.0.2.2:8084/user/get');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        List data = jsonDecode(response.body);
        _user = data.map((e) => User.fromJson(e)).toList();
      }
    } catch (e) {
      print("Error:$e");
    }
    _isloading = false;
    notifyListeners();
  }
}
