import 'package:http/http.dart' as http;

class LikeService {
  Future<bool> likeAd(String adId) async {
    final url = Uri.parse('https://your-api.com/ads/$adId/like');

    final response = await http.post(url);

    if (response.statusCode == 200) {
      return true;
    } else {
      print("خطأ أثناء إرسال الإعجاب: ${response.body}");
      return false;
    }
  }
}
