//
class Ad {
  final int id;
  final String title;
  final String content;
  final List<String> images;
  final List<String> tags;

  final int views;
  final DateTime date;
  final String? phone;
  final String? vendorName;
  final String? vendorLogoUrl;

  Ad({
    required this.id,
    required this.title,
    required this.content,
    required this.tags,
    required this.images,
    required this.views,
    required this.date,
    this.phone,
    this.vendorName,
    this.vendorLogoUrl,
  });

  factory Ad.fromJson(Map<String, dynamic> json) {
    return Ad(
      id: json['id'] is int ? json['id'] : int.parse('${json['id']}'),
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      tags: json['tags'] == null
          ? []
          : (json['tags'] as List).map((tag) => tag.toString()).toList(),
      images:
          (json['images'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      views: json['views'] is int
          ? json['views']
          : int.parse('${json['views'] ?? 0}'),
      date: json['date'] != null
          ? DateTime.parse(json['date'])
          : DateTime.now(),
      phone: json['phone']?.toString(),
      vendorName: json['vendor_name']?.toString(),
      vendorLogoUrl: json['vendor_logo']?.toString(),
    );
  }
}
