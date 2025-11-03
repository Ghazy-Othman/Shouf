import 'package:flutter/material.dart';
import '../data/fake_categories.dart';
import '../data/fake_ads.dart';
import '../widgets/category_item.dart';
import '../widgets/facebook_style_ad_card.dart';
import '../search/search_delegate.dart';
import '../widgets/ad_post_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      // محاكاة تحميل البيانات (مثلاً من الإنترنت)
      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          isLoading = false;
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final topViewedAds = [...fakeAds]
      ..sort((a, b) => b.views.compareTo(a.views))
      ..length = fakeAds.length < 5 ? fakeAds.length : 5;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Ads",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(context: context, delegate: AdSearchDelegate());
            },
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.pushNamed(context, '/profile');
            },
          ),
        ],
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 📂 الفئات
                  Container(
                    padding: const EdgeInsets.all(16),
                    color: Colors.blue.withOpacity(0.05),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'الفئات',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 100,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: fakeCategories.length,
                            itemBuilder: (context, index) {
                              return CategoryItem(
                                category: fakeCategories[index],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 🔥 الأكثر مشاهدة
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'الإعلانات الأكثر مشاهدة',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 300,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: topViewedAds.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: SizedBox(
                            width: 280,
                            child: AdPostCard(ad: topViewedAds[index]),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  // 📰 جميع الإعلانات
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'جميع الإعلانات',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ListView.builder(
                    itemCount: fakeAds.length,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: FacebookStyleAdCard(ad: fakeAds[index]),
                      );
                    },
                  ),
                ],
              ),
            ),

      // ✅ زر عائم "إضافة إعلان"
    );
  }
}
