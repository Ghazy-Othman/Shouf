//
//
//
import 'package:plat/constants/api_constant.dart';
import 'package:plat/models/ai_ad_response.dart';
import 'package:plat/services/api_helper.dart';

class AIService {
  ///
  static Future<AIAdResponse> optimizedAdText(Map<String, dynamic> data) async {
    try {
      final res = await ApiHelper.post(
        ApiConstants.aiImproveAd,
        needAuth: true,
        data: data,
      );
      if (res.statusCode! >= 200 && res.statusCode! <= 300) {
        final data = res.data['data'];
        return AIAdResponse.fromJson(data);
      } else {
        throw Exception("Failed to connect to AI");
      }
    } catch (e) {
      rethrow;
    }
  }
}
