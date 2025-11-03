class User {
  final int id;
  final String name;
  final String email;
  final String? profilePicture;
  final bool isVendor;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Vendor? vendor;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.profilePicture,
    required this.isVendor,
    required this.createdAt,
    required this.updatedAt,
    this.vendor,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      profilePicture: json['profile_picture'],
      isVendor: json['is_vendor'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      vendor: json['vendor'] != null ? Vendor.fromJson(json['vendor']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "profile_picture": profilePicture,
      "is_vendor": isVendor,
      "created_at": createdAt.toIso8601String(),
      "updated_at": updatedAt.toIso8601String(),
      "vendor": vendor?.toJson(),
    };
  }
}

class Vendor {
  final int id;
  final int userId;
  final String shopName;
  final String? address;
  final String? description;
  final String? phoneNumber;
  final String? websiteUrl;
  final String? logo;
  final String? businessHours;
  final String? socialLinks;
  final double rating;
  final DateTime createdAt;
  final DateTime updatedAt;

  Vendor({
    required this.id,
    required this.userId,
    required this.shopName,
    this.address,
    this.description,
    this.phoneNumber,
    this.websiteUrl,
    this.logo,
    this.businessHours,
    this.socialLinks,
    required this.rating,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Vendor.fromJson(Map<String, dynamic> json) {
    return Vendor(
      id: json['id'],
      userId: json['user_id'],
      shopName: json['shop_name'],
      address: json['address'],
      description: json['description'],
      phoneNumber: json['phone_number'],
      websiteUrl: json['website_url'],
      logo: json['logo'],
      businessHours: json['business_hours'],
      socialLinks: json['social_links'],
      rating: (json['rating'] ?? 0).toDouble(),
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "user_id": userId,
      "shop_name": shopName,
      "address": address,
      "description": description,
      "phone_number": phoneNumber,
      "website_url": websiteUrl,
      "logo": logo,
      "business_hours": businessHours,
      "social_links": socialLinks,
      "rating": rating,
      "created_at": createdAt.toIso8601String(),
      "updated_at": updatedAt.toIso8601String(),
    };
  }
}
