import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'api_helper.dart';

class AuthService {
  static const String baseUrl =
      'https://lightyellow-salamander-713468.hostingersite.com/api/v1';

  /// Register a new user
  static Future<String?> register(
    String name,
    String email,
    String password,
  ) async {
    try {
      final response = await ApiHelper.post(
        '$baseUrl/users/auth/register',
        data: {
          'name': name,
          'email': email,
          'password': password,
          'role': 'user',
        },
      );

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return null;
      } else {
        final errorData = response.data;
        return errorData['message'] ??
            'An unknown error occurred during registration.';
      }
    } on DioException catch (e) {
      if (e.response != null) {
        final errorData = e.response!.data;
        return errorData['message'] ?? 'An unknown server error occurred.';
      } else {
        return e.response?.data;
      }
    }
  }

  static Future<String?> login(
    String email,
    String password,
    String text,
  ) async {
    try {
      final response = await ApiHelper.post(
        '$baseUrl/users/auth/login',
        data: {'email': email, 'password': password},
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['token'] != null) {
          final token = data['token'];
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('token', token);
          return null;
        }
      }
      final errorData = response.data;
      return errorData['message'] ?? 'Incorrect email or password.';
    } on DioException catch (e) {
      if (e.response != null) {
        final errorData = e.response!.data;
        return errorData['message'] ?? 'Incorrect email or password.';
      } else {
        return "Failed to connect to the server. Please check your internet connection.";
      }
    }
  }

  static Future<String?> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    try {
      final response = await ApiHelper.put(
        '$baseUrl/users/change-password',
        data: {'currentPassword': currentPassword, 'newPassword': newPassword},
        needAuth: true,
      );

      if (response.statusCode == 200) {
        return null;
      }

      final errorData = response.data;
      return errorData['message'] ?? 'Failed to change password.';
    } on DioException catch (e) {
      if (e.response != null) {
        final errorData = e.response!.data;
        return errorData['message'] ?? 'Failed to change password.';
      } else {
        return "Failed to connect to the server. Please check your internet connection.";
      }
    }
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    return token != null && token.isNotEmpty;
  }

  static Future<String?> forgetPassword(String email) async {
    try {
      final response = await ApiHelper.post(
        '$baseUrl/users/auth/forget-password',
        data: {'email': email},
      );

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return null;
      } else {
        final errorData = response.data;
        return errorData['message'] ?? 'An unknown error occurred.';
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

  static Future<String?> becomeVendor({
    required String shopName,
    required String address,
    required String description,
    required String phoneNumber,
    String? websiteUrl,
    String? facebookLink,
    String? instagramLink,
    required File logoFile,
  }) async {
    try {
      final Map<String, dynamic> data = {
        'shop_name': shopName,
        'address': address,
        'description': description,
        'phone_number': phoneNumber,
      };

      if (websiteUrl != null) data['website_url'] = websiteUrl;

      if (facebookLink != null) data['social_links[facebook]'] = facebookLink;
      if (instagramLink != null)
        data['social_links[instagram]'] = instagramLink;

      final Map<String, File> files = {'logo': logoFile};

      final response = await ApiHelper.post(
        '$baseUrl/vendors',
        data: data,
        files: files,
        needAuth: true,
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        final errorData = response.data;
        return errorData['message'] ?? 'Failed to become a vendor.';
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

  static Future<String?> updateVendorProfile({
    String? shopName,
    String? phoneNumber,
    String? description,
    File? logoFile,
  }) async {
    try {
      final Map<String, dynamic> data = {};
      if (shopName != null) data['shop_name'] = shopName;
      if (phoneNumber != null) data['phone_number'] = phoneNumber;
      if (description != null) data['description'] = description;

      final Map<String, File> files = {};
      if (logoFile != null) {
        files['logo'] = logoFile;
      }

      final response = await ApiHelper.put(
        '$baseUrl/vendors/update',
        data: data,
        files: files,
        needAuth: true,
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        final errorData = response.data;
        return errorData['message'] ?? 'Failed to update vendor profile.';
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

  static Future<List<dynamic>?> getTags() async {
    try {
      final response = await ApiHelper.get('$baseUrl/tags', needAuth: false);

      if (response.statusCode == 200) {
        final List<dynamic> tags = response.data;
        return tags;
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (e.response != null) {
        print('Failed to get tags. Status: ${e.response!.statusCode}');
      } else {
        print('An error occurred: $e');
      }
      return null;
    }
  }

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
        final errorData = response.data;
        return errorData['message'] ?? 'Failed to create tag.';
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

  static Future<List<dynamic>?> getVendorTags() async {
    try {
      final response = await ApiHelper.get(
        '$baseUrl/vendors/tags',
        needAuth: true,
      );

      if (response.statusCode == 200) {
        final List<dynamic> tags = response.data;
        return tags;
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (e.response != null) {
        print('Failed to get vendor tags. Status: ${e.response!.statusCode}');
      } else {
        print('An error occurred: $e');
      }
      return null;
    }
  }

  static Future<String?> addVendorTags(List<int> tagIds) async {
    try {
      final response = await ApiHelper.post(
        '$baseUrl/vendors/tags/add',
        data: {'tag_ids': tagIds},
        needAuth: true,
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        final errorData = response.data;
        return errorData['message'] ?? 'Failed to add tags to vendor.';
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

  static Future<String?> updateVendorTags(List<int> tagIds) async {
    try {
      final response = await ApiHelper.put(
        '$baseUrl/vendors/tags/update',
        data: {'tag_ids': tagIds},
        needAuth: true,
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        final errorData = response.data;
        return errorData['message'] ?? 'Failed to update vendor tags.';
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

  static Future<String?> deleteVendorTags(List<int> tagIds) async {
    try {
      final response = await ApiHelper.delete(
        '$baseUrl/vendors/tags/delete',
        data: {'tag_ids': tagIds},
        needAuth: true,
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        final errorData = response.data;
        return errorData['message'] ?? 'Failed to delete vendor tags.';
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
