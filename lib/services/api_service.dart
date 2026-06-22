import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/campus_tip.dart';

class ApiService {
  Future<List<CampusTip>> fetchTips() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((item) => CampusTip.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  }
}