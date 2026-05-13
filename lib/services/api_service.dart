import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/item_model.dart';

class ApiService {
  // Singleton instance
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  final String _baseUrl = 'https://hacker-news.firebaseio.com/v0';

  // 1. Fetch Top Stories IDs
  Future<List<int>> fetchTopStoryIds() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/topstories.json'));

      if (response.statusCode == 200) {
        List<dynamic> ids = json.decode(response.body);
        // Sirf top 30-50 IDs le rahe hain performance ke liye
        return ids.cast<int>().take(40).toList();
      } else {
        throw Exception('Failed to load top stories');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // 2. Fetch Item Details (Story or Comment)
  Future<ItemModel> fetchItem(int id) async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/item/$id.json'));

      if (response.statusCode == 200) {
        return ItemModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load item $id');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // 3. Fetch Multiple Items (useful for comments or list rows)
  Future<List<ItemModel>> fetchItems(List<int> ids) async {
    // Saari IDs ke liye parallel requests bhej rahe hain
    final futures = ids.map((id) => fetchItem(id));
    return Future.wait(futures);
  }
}