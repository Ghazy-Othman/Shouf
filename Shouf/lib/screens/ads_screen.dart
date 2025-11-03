import 'package:flutter/material.dart';
import '../models/ad_model.dart';
import '../services/ad_service.dart';
import '../widgets/facebook_style_ad_card.dart';

class AdsScreen extends StatefulWidget {
  const AdsScreen({super.key});

  @override
  State<AdsScreen> createState() => _AdsScreenState();
}

class _AdsScreenState extends State<AdsScreen> {
  List<AdModel> ads = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () => _loadAds());
  }

  void _loadAds() async {
    try {
      final data = await AdService.fetchAds();
      setState(() {
        ads = data;
        isLoading = false;
      });
    } catch (e) {
      print("فشل في تحميل الإعلانات: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("الإعلانات"),
        backgroundColor: Colors.blue,
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ads.isEmpty
          ? const Center(
              child: Text(
                "لا توجد إعلانات حالياً",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: ads.length,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: FacebookStyleAdCard(ad: ads[index]),
              ),
            ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final added = await Navigator.pushNamed(context, '/addAd');
          if (added == true) {
            _loadAds(); // إعادة تحميل الإعلانات بعد الإضافة
          }
        },
        icon: const Icon(Icons.add),
        label: const Text("إضافة إعلان"),
        backgroundColor: Colors.blue,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
