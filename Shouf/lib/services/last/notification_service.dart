import 'package:plat/constants/api_constant.dart';
import 'package:plat/models/notification.dart';
import 'package:plat/services/api_helper.dart';

class NotificationService {
  static Future<List<NotificationModel>> getNotifications() async {
    final response = await ApiHelper.get(
      ApiConstants.notifications,
      needAuth: true,
    );
    if (response.statusCode == 200) {
      final data = response.data['data'] as List;
      return data.map((e) => NotificationModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch notifications");
    }
  }
}
