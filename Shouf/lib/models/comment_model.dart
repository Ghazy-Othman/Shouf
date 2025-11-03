class Comment {
  final String? id;
  final String adId;
  final String userName;
  final String text;
  final DateTime createdAt;

  Comment({
    this.id,
    required this.adId,
    required this.userName,
    required this.text,
    required this.createdAt,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      id: json['id']?.toString(),
      adId: json['ad_id'].toString(),
      userName: json['user_name'],
      text: json['text'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'ad_id': adId,
      'user_name': userName,
      'text': text,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
