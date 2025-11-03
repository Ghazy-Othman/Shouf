import '../models/comment_model.dart';

class CommentService {
  // محاكاة قاعدة بيانات مؤقتة داخل الذاكرة
  static final List<Comment> _comments = [];

  static Future<List<Comment>> fetchComments(String adId) async {
    await Future.delayed(
      const Duration(milliseconds: 300),
    ); // محاكاة تأخير الشبكة
    return _comments.where((comment) => comment.adId == adId).toList();
  }

  static Future<void> addComment(Comment comment) async {
    await Future.delayed(
      const Duration(milliseconds: 200),
    ); // محاكاة تأخير الحفظ
    _comments.add(comment);
  }
}
