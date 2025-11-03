import 'package:flutter/material.dart';
import 'package:plat/services/friends_service.dart';
import '../models/friend_model.dart';
import '../models/ad_model.dart';
import '../screens/friend_ads_screen.dart'; // ✅ تأكد من استيرادها
import '../data/fake_ads.dart'; // ✅ مؤقتًا، استيراد بيانات الإعلانات

class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key});

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  final FriendService _service = FriendService();
  bool _showSuggestions = true;

  late List<Friend> suggestions;
  late List<Friend> myFriends;

  @override
  void initState() {
    super.initState();
    suggestions = _service.getSuggestedFriends();
    myFriends = _service.getMyFriends();
  }

  @override
  Widget build(BuildContext context) {
    final currentList = _showSuggestions ? suggestions : myFriends;

    return Scaffold(
      appBar: AppBar(title: const Text("الأصدقاء")),
      body: Column(
        children: [
          // أزرار أعلى الصفحة
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => setState(() => _showSuggestions = true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _showSuggestions
                          ? Colors.blue
                          : Colors.grey[300],
                      foregroundColor: _showSuggestions
                          ? Colors.white
                          : Colors.black,
                    ),
                    child: const Text("اقتراحات"),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => setState(() => _showSuggestions = false),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: !_showSuggestions
                          ? Colors.blue
                          : Colors.grey[300],
                      foregroundColor: !_showSuggestions
                          ? Colors.white
                          : Colors.black,
                    ),
                    child: const Text("أصدقائي"),
                  ),
                ),
              ],
            ),
          ),

          // القائمة
          Expanded(
            child: ListView.builder(
              itemCount: currentList.length,
              itemBuilder: (context, index) {
                final friend = currentList[index];

                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(friend.imageUrl),
                  ),
                  title: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FriendAdsScreen(
                            pageName: friend.name,
                            allAds: fakeAds, // ✅ مؤقتًا: بيانات الإعلانات
                          ),
                        ),
                      );
                    },
                    child: Text(
                      friend.name,
                      style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  trailing: _showSuggestions
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.check,
                                color: Colors.green,
                              ),
                              onPressed: () async {
                                await _service.followFriend(friend.id);
                                setState(() {
                                  suggestions.removeAt(index);
                                  myFriends.add(friend);
                                });
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, color: Colors.red),
                              onPressed: () async {
                                await _service.rejectFriend(friend.id);
                                setState(() {
                                  suggestions.removeAt(index);
                                });
                              },
                            ),
                          ],
                        )
                      : null,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
