import 'package:flutter/material.dart';
import '../models/ad_model.dart';
import '../widgets/facebook_style_ad_card.dart';

class FriendAdsScreen extends StatefulWidget {
  final String pageName;
  final List<AdModel> allAds;

  const FriendAdsScreen({
    super.key,
    required this.pageName,
    required this.allAds,
  });

  @override
  State<FriendAdsScreen> createState() => _FriendAdsScreenState();
}

class _FriendAdsScreenState extends State<FriendAdsScreen> {
  late List<AdModel> userAds;

  @override
  void initState() {
    super.initState();
    _filterAds();
  }

  void _filterAds() {
    userAds = widget.allAds
        .where((ad) => ad.pageName == widget.pageName)
        .toList();
  }

  Future<void> _refresh() async {
    // يمكنك هنا جلب الإعلانات مجددًا من الخادم في حال الربط الحقيقي
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _filterAds();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("إعلانات ${widget.pageName}"),
        backgroundColor: Colors.blue,
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: userAds.isEmpty
            ? ListView(
                // ضروري لتعمل RefreshIndicator في حال القائمة فارغة
                children: [
                  Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 100),
                      child: Text("لا توجد إعلانات لهذا المستخدم"),
                    ),
                  ),
                ],
              )
            : ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: userAds.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return FacebookStyleAdCard(ad: userAds[index]);
                },
              ),
      ),
    );
  }
}
