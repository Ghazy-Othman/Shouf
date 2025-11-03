class AIAdResponse {
  final String original;
  final String corrected;
  final String headline;
  final Map<String, Variant> variants;

  AIAdResponse({
    required this.original,
    required this.corrected,
    required this.headline,
    required this.variants,
  });

  factory AIAdResponse.fromJson(Map<String, dynamic> json) {
    final variants = <String, Variant>{};
    (json['variants'] as Map<String, dynamic>).forEach((key, value) {
      variants[key] = Variant.fromJson(value);
    });

    return AIAdResponse(
      original: json['original'],
      corrected: json['corrected'],
      headline: json['headline'],
      variants: variants,
    );
  }
}

class Variant {
  final String short;
  final String medium;
  final String long;
  final List<String> bullets;

  Variant({
    required this.short,
    required this.medium,
    required this.long,
    required this.bullets,
  });

  factory Variant.fromJson(Map<String, dynamic> json) {
    return Variant(
      short: json['short'],
      medium: json['medium'],
      long: json['long'],
      bullets: List<String>.from(json['bullets']),
    );
  }
}
