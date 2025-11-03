//
import 'package:dio/dio.dart';
import 'package:plat/constants/api_constant.dart';
import 'package:plat/models/tag.dart';
import 'package:plat/services/api_helper.dart';

class TagService {
  ///
  static Future<List<Tag>> getTags() async {
    try {
      final response = await ApiHelper.get(ApiConstants.tagsList);

      if (response.statusCode == 200) {
        final List<dynamic> tagsJson = response.data['data']['tags'];
        return tagsJson.map((json) => Tag.fromJson(json)).toList();
      } else {
        throw Exception(
          "Error ${response.statusCode}: ${response.statusMessage}",
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception("API Error: ${e.response?.data ?? e.message}");
      } else {
        throw Exception("Network Error: ${e.message}");
      }
    } catch (e) {
      throw Exception("Unexpected error: $e");
    }
  }

  ///
  static Future<Map<String,dynamic>> suggestNewTag(Map<String, dynamic> data) async {
    try {
      final response = await ApiHelper.post(
        ApiConstants.aiCheckTag,
        data: data,
        needAuth: true,
      );
      if (response.statusCode == 200) {
        final data = response.data['data'];
        return {
          "message" : data['message'],
          "matched" : data['matched_tags'] as List
        };
      } else {
        throw Exception(
          "Error ${response.statusCode}: ${response.statusMessage}",
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception("API Error: ${e.response?.data ?? e.message}");
      } else {
        throw Exception("Network Error: ${e.message}");
      }
    } catch (e) {
      throw Exception("Unexpected error: $e");
    }
  }
}
