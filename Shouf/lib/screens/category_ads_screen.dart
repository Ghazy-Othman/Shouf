import 'package:flutter/material.dart';
import '../data/fake_ads.dart';
import '../widgets/ad_post_card.dart';

class CategoryAdsScreen extends StatelessWidget {
  final String categoryId;
  final String categoryName;

  const CategoryAdsScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context) {
    final filteredAds = fakeAds
        .where((ad) => ad.categoryId == categoryId)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(categoryName), backgroundColor: Colors.blue),
      body: filteredAds.isEmpty
          ? const Center(
              child: Text(
                'لا توجد إعلانات في هذه الفئة',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: filteredAds.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: AdPostCard(ad: filteredAds[index]),
                );
              },
            ),
    );
  }
}
