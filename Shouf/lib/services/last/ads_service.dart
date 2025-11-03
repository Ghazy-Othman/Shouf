//
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:plat/constants/api_constant.dart';
import 'package:plat/models/ad.dart';
import 'package:plat/services/api_helper.dart';

class AdService {
  /// Add a new ad (body/data and optional files)
  Future<void> addAd(
    Map<String, dynamic> data, {
    Map<String, File>? files,
  }) async {
    try {
      final response = await ApiHelper.post(
        ApiConstants.addAd,
        data: data,
        files: files,
        needAuth: true,
      );
      if (response.statusCode == 200) {
        return;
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

  /// Get a single ad by id
  Future<Ad> getAd(int id) async {
    try {
      final response = await ApiHelper.get(ApiConstants.adShow(id.toString()));
      if (response.statusCode == 200) {
        final ad = Ad.fromJson(response.data['data']);
        return ad;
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

  /// Get all ads (possibly paginated)
  Future<List<Ad>> getAllAds({Map<String, dynamic>? query}) async {
    try {
      final response = await ApiHelper.get(
        ApiConstants.adsList,
        queryParams: query,
      );
      if (response.statusCode == 200) {
        final List<dynamic> ads = response.data['data'];
        return ads.map((ad) => Ad.fromJson(ad)).toList();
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

  /// Get ads data for the Home page (cards, categories, top viewed, etc.)
  Future<dynamic> getHomePageAds() async {
    // TODO: implement real API call to fetch homepage structured data
    // Example:
    // final res = await ApiHelper.get(_homeEndpoint, needAuth: false);
    // return res.data;
    throw UnimplementedError('getHomePageAds not implemented yet');
  }

  /// Update ad by id
  Future<Response> updateAd(
    String id,
    Map<String, dynamic> data, {
    Map<String, File>? files,
  }) async {
    // TODO: implement real API call
    // return await ApiHelper.put('$_base/$id', data: data, files: files, needAuth: true);
    throw UnimplementedError('updateAd not implemented yet');
  }

  /// Delete ad by id
  Future<Response> deleteAd(String id) async {
    // TODO: implement real API call
    // return await ApiHelper.delete('$_base/$id', needAuth: true);
    throw UnimplementedError('deleteAd not implemented yet');
  }
}
