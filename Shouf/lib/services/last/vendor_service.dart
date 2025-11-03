//
//
//
import 'package:plat/constants/api_constant.dart';
import 'package:plat/services/api_helper.dart';

class VendorService {
  ///
  static Future<List<dynamic>> getAllVendors() async {
    try {
      final response = await ApiHelper.get("${ApiConstants.baseUrl}/vendors");
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        final List<dynamic> data = response.data;
        return data ;
      } else {
        throw Exception("Failed to load vendors");
      }
    } catch (e) {
      return [];
    }
  }
}
