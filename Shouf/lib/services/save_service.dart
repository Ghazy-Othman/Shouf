import 'package:http/http.dart' as http;

class SaveService {
  Future<bool> saveAd(String adId) async {
    final url = Uri.parse('https://your-api.com/ads/$adId/save');

    final response = await http.post(url);

    if (response.statusCode == 200) {
      return true;
    } else {
      print("خطأ أثناء حفظ الإعلان: ${response.body}");
      return false;
    }
  }
}
