import 'package:flutter/material.dart';
import '../data/fake_ads.dart';
import '../widgets/ad_post_card.dart';

class AdSearchDelegate extends SearchDelegate {
  // 🧠 قائمة الكلمات التي تم البحث عنها سابقًا
  static List<String> searchHistory = [];

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    // حفظ الكلمة في السجل (بدون تكرار)
    if (query.isNotEmpty && !searchHistory.contains(query)) {
      searchHistory.insert(0, query); // أضف في بداية القائمة
    }

    final results = fakeAds.where((ad) {
      final searchLower = query.toLowerCase();
      return ad.title.toLowerCase().contains(searchLower) ||
          ad.description.toLowerCase().contains(searchLower) ||
          ad.categoryId.toLowerCase().contains(searchLower) ||
          (ad.contactNumber?.contains(query) ?? false);
    }).toList();

    if (results.isEmpty) {
      return const Center(child: Text("لا توجد نتائج مطابقة."));
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        return AdPostCard(ad: results[index]);
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final filteredSuggestions = searchHistory
        .where((s) => s.toLowerCase().contains(query.toLowerCase()))
        .toList();

    if (filteredSuggestions.isEmpty) {
      return const Center(child: Text("لا توجد اقتراحات"));
    }

    return StatefulBuilder(
      builder: (context, setState) {
        return ListView.builder(
          itemCount: filteredSuggestions.length,
          itemBuilder: (context, index) {
            final suggestion = filteredSuggestions[index];
            return ListTile(
              leading: const Icon(Icons.history),
              title: Text(suggestion),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  searchHistory.remove(suggestion);
                  setState(() {}); // ⬅️ هذا هو المفتاح لإعادة البناء
                },
              ),
              onTap: () {
                query = suggestion;
                showResults(context);
              },
            );
          },
        );
      },
    );
  }
}
