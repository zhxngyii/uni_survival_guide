import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {

  Future<void> saveFavourites(List<String> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('favourites', jsonEncode(items));
  }

  Future<List<String>> loadFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('favourites');
    if (data == null) return [];
    return List<String>.from(jsonDecode(data));
  }

  Future<void> setPremium(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_premium', value);
  }

  Future<bool> getPremium() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('is_premium') ?? false;
  }
} 