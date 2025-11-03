// lib/services/fake_ad_service.dart
import '../models/ad_model.dart';

class FakeAdService {
  static List<AdModel> _ads = [
    AdModel(
      id: '1',
      categoryId: '1',
      title: 'سيارة للبيع',
      description: 'سيارة بحالة ممتازة للبيع.',
      images: ['assets/images/placeholder.png'],
      contactNumber: '0599123456',
      views: 0,
      pageName: 'معرض السيارات',
      pageProfileImage: 'assets/images/profile1.png',
    ),
  ];

  static Future<List<AdModel>> fetchAds() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _ads;
  }

  static Future<void> addAd(AdModel ad) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _ads.add(ad);
  }
}
