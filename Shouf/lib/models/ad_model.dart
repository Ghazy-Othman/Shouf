class AdModel {
  final String id;
  final String categoryId;
  final String title;
  final String description;
  final List<String> images;
  final String? contactNumber;
  final int views;
  final String pageName;
  final String pageProfileImage;

  AdModel({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.description,
    required this.images,
    this.contactNumber,
    required this.views,
    required this.pageName,
    required this.pageProfileImage,
  });

  factory AdModel.fromJson(Map<String, dynamic> json) {
    return AdModel(
      id: json['id'].toString(),
      categoryId: json['category_id'].toString(),
      title: json['title'],
      description: json['description'],
      images: List<String>.from(json['images'] ?? []),
      contactNumber: json['contact_number'],
      views: json['views'] ?? 0,
      pageName: json['page_name'],
      pageProfileImage: json['page_profile_image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'category_id': categoryId,
      'title': title,
      'description': description,
      'images': images,
      'contact_number': contactNumber,
      'views': views,
      'page_name': pageName,
      'page_profile_image': pageProfileImage,
    };
  }
}
