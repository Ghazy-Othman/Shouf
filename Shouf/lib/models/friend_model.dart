class Friend {
  final String id;
  final String name;
  final String imageUrl;
  bool isFollowing; // لمعرفة إن كان المستخدم يتابع الحساب بالفعل

  Friend({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.isFollowing = false,
  });

  // من JSON (إذا أتى من API)
  factory Friend.fromJson(Map<String, dynamic> json) {
    return Friend(
      id: json['id'],
      name: json['name'],
      imageUrl: json['imageUrl'],
      isFollowing: json['isFollowing'] ?? false,
    );
  }

  // إلى JSON (للإرسال للباكند)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'isFollowing': isFollowing,
    };
  }
}
