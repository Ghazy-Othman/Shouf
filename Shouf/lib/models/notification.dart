import 'package:plat/models/ad.dart';

class NotificationModel {
  final int id;
  final Ad ad;

  final String status;
  final String message;
  final DateTime createdAt;

  NotificationModel({
    required this.id,
    required this.ad,
    required this.status,
    required this.message,
    required this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'],
      ad: Ad.fromJson(json['ad']),
      status: json['status'],
      message: json['message'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
