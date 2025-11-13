import "package:http/http.dart" as http;
import 'dart:convert';

import 'package:shaded_image_masj/post_pagination/post_model.dart';

class PaginationRepository {
  static const String _baseUrl = 'http://jsonplaceholder.typicode.com/posts';

  Future<List<PostModel>> fetchPosts(int page, int limit) async {
    print("page: $page, limit: $limit");
    final response = await http.get(
      Uri.parse('$_baseUrl?_page=$page&_limit=$limit'),
    );
    print("response: ${response.statusCode}");

    if (response.statusCode == 200) {
      List<dynamic> jsonResponse = jsonDecode(response.body);
      return jsonResponse.map((data) => PostModel.fromJson(data)).toList();
    } else {
      throw Exception('Failed to load posts');
    }
  }
}
