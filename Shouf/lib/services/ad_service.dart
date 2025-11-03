// lib/services/ad_service.dart

import 'dart:io';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/ad_model.dart';

class AdService {
  static const String baseUrl =
      'https://lightyellow-salamander-713468.hostingsite.com/api/v1';

  static final Dio _dio = Dio();

  // دالة مساعدة للحصول على التوكن
  static Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  /// جلب جميع الإعلانات
  static Future<List<AdModel>> fetchAds() async {
    try {
      final response = await _dio.get('$baseUrl/ads');

      if (response.statusCode == 200) {
        final List data = response.data;
        return data.map((json) => AdModel.fromJson(json)).toList();
      } else {
        // إرجاع قائمة فارغة في حالة فشل الاستجابة
        print("HTTP Error: ${response.statusCode}");
        return [];
      }
    } on DioException catch (e) {
      // إرجاع قائمة فارغة في حالة وجود خطأ في الشبكة
      print("Error fetching ads: $e");
      return [];
    }
  }

  /// إضافة إعلان جديد
  static Future<String?> addAd({
    required String title,
    required String description,
    required String categoryName,
    required File image,
    required List<String> tags,
  }) async {
    try {
      final formData = FormData.fromMap({
        'title': title,
        'description': description,
        'category_name': categoryName,
        'tags': tags,
        'image': await MultipartFile.fromFile(
          image.path,
          filename: image.path.split('/').last,
        ),
      });

      final token = await _getToken();
      if (token == null) {
        return 'Authentication token is missing. Please log in.';
      }

      final response = await _dio.post(
        '$baseUrl/ads',
        data: formData,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 201) {
        return null;
      } else {
        return response.data['message'] ?? 'Failed to add ad.';
      }
    } on DioException catch (e) {
      if (e.response != null) {
        final errorData = e.response!.data;
        return errorData['message'] ?? 'A server error occurred.';
      } else {
        return "Failed to connect to the server. Please check your internet connection.";
      }
    }
  }
}
