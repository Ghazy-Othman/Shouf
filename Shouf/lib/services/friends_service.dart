import '../models/friend_model.dart';

class FriendService {
  // بيانات اقتراحات أصدقاء وهمية
  List<Friend> getSuggestedFriends() {
    return [
      Friend(
        id: '1',
        name: 'أحمد',
        imageUrl: 'https://i.pravatar.cc/150?img=1',
      ),
      Friend(
        id: '2',
        name: 'سارة',
        imageUrl: 'https://i.pravatar.cc/150?img=2',
      ),
      Friend(
        id: '3',
        name: 'خالد',
        imageUrl: 'https://i.pravatar.cc/150?img=3',
      ),
    ];
  }

  // بيانات أصدقائي الوهمية
  List<Friend> getMyFriends() {
    return [
      Friend(
        id: '4',
        name: 'ليلى',
        imageUrl: 'https://i.pravatar.cc/150?img=4',
      ),
      Friend(id: '5', name: 'عمر', imageUrl: 'https://i.pravatar.cc/150?img=5'),
    ];
  }

  // محاكاة إرسال طلب متابعة
  Future<void> followFriend(String friendId) async {
    // لاحقًا: إرسال الطلب إلى API
    await Future.delayed(const Duration(milliseconds: 500));
  }

  // محاكاة رفض اقتراح
  Future<void> rejectFriend(String friendId) async {
    // لاحقًا: إرسال الطلب إلى API
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
