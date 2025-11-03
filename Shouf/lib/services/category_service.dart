// lib/services/category_service.dart

import 'dart:convert';
import 'package:dio/dio.dart';
import '../models/category_model.dart';
import 'api_helper.dart'; // تأكد من استيراد ApiHelper

class CategoryService {
  static const String baseUrl =
      'https://lightyellow-salamander-713468.hostingsite.com/api/v1';

  // جلب جميع الفئات (الوسوم)
  static Future<List<CategoryModel>> fetchCategories() async {
    try {
      final response = await ApiHelper.get('$baseUrl/tags');
      final List data = response.data;
      return data.map((json) => CategoryModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'فشل في تحميل الفئات');
    }
  }

  // إضافة فئة جديدة (وسم)
  static Future<String?> createTag(String name) async {
    try {
      final response = await ApiHelper.post(
        '$baseUrl/tags',
        data: {'name': name},
        needAuth: true,
      );
      if (response.statusCode == 201) {
        return null;
      } else {
        return response.data['message'] ?? 'فشل في إضافة الفئة.';
      }
    } on DioException catch (e) {
      return e.response?.data['message'] ?? 'حدث خطأ في الخادم.';
    }
  }

  // حذف فئة (وسم)
  static Future<String?> deleteTag(String id) async {
    try {
      final response = await ApiHelper.delete(
        '$baseUrl/tags/$id',
        needAuth: true,
      );
      if (response.statusCode == 200) {
        return null;
      } else {
        return response.data['message'] ?? 'فشل في حذف الفئة.';
      }
    } on DioException catch (e) {
      return e.response?.data['message'] ?? 'حدث خطأ في الخادم.';
    }
  }
}
