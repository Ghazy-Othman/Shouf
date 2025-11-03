import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/comment_model.dart';

class CommentService {
  static const String baseUrl = 'https://your-api.com'; // غيّر هذا

  static Future<List<Comment>> fetchComments(String adId) async {
    final response = await http.get(Uri.parse('$baseUrl/comments?ad_id=$adId'));

    if (response.statusCode == 200) {
      final List jsonData = jsonDecode(response.body);
      return jsonData.map((item) => Comment.fromJson(item)).toList();
    } else {
      throw Exception('فشل في تحميل التعليقات');
    }
  }

  static Future<void> addComment(Comment comment) async {
    final response = await http.post(
      Uri.parse('$baseUrl/comments'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(comment.toJson()),
    );

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception('فشل في إرسال التعليق');
    }
  }
}
