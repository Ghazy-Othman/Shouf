//
import 'package:plat/models/ad.dart';

class VendorModel {
  final int id;
  final int userId;
  final String shopName;
  final String? address;
  final String? description;
  final String? phoneNumber;
  final String? websiteUrl;
  final String? logo; // url
  final List<String> socialLinks;
  final double rating;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Map<String, dynamic>? user;
  final List<Ad> ads;
  final List<String> tags;

  VendorModel({
    required this.id,
    required this.userId,
    required this.shopName,
    this.address,
    this.description,
    this.phoneNumber,
    this.websiteUrl,
    this.logo,
    this.socialLinks = const [],
    required this.rating,
    required this.createdAt,
    required this.updatedAt,
    this.user,
    this.ads = const [],
    this.tags = const [],
  });

  factory VendorModel.fromJson(Map<String, dynamic> json) {
    final adsJson = json['ads'] as List<dynamic>? ?? [];
    final tagsJson = json['tags'] as List<dynamic>? ?? [];

    return VendorModel(
      id: json['id'],
      userId: json['user_id'] ?? 0,
      shopName: json['shop_name'] ?? '',
      address: json['address'],
      description: json['description'],
      phoneNumber: json['phone_number'],
      websiteUrl: json['website_url'],
      logo: json['logo'],
      socialLinks: json['social_links'] != null
          ? List<String>.from(json['social_links'])
          : [],
      rating: (json['rating'] ?? 0).toDouble(),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : DateTime.now(),
      user: json['user'] as Map<String, dynamic>?,
      ads: adsJson.map((a) => Ad.fromJson(a)).toList(),
      tags: tagsJson.map((t) => t.toString()).toList(),
    );
  }

  // Map<String, dynamic> toJson() {
  //   return {
  //     'id': id,
  //     'user_id': userId,
  //     'shop_name': shopName,
  //     'address': address,
  //     'description': description,
  //     'phone_number': phoneNumber,
  //     'website_url': websiteUrl,
  //     'logo': logo,
  //     'business_hours': businessHours,
  //     'social_links': socialLinks,
  //     'rating': rating,
  //     'created_at': createdAt.toIso8601String(),
  //     'updated_at': updatedAt.toIso8601String(),
  //     'user': user,
  //     'ads': ads.map((a) => a.toJson()).toList(),
  //     'tags': tags,
  //   };
  // }
}
