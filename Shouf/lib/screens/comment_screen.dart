import 'package:flutter/material.dart';
import '../models/comment_model.dart';
import '../services/comment_service.dart' as CommentService;

class CommentsScreen extends StatefulWidget {
  final String adId;

  const CommentsScreen({super.key, required this.adId});

  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}

class _CommentsScreenState extends State<CommentsScreen> {
  List<Comment> comments = [];
  final TextEditingController _controller = TextEditingController();
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadComments();
  }

  void _loadComments() async {
    final fetchedComments = await CommentService.CommentService.fetchComments(
      widget.adId,
    );
    setState(() {
      comments = fetchedComments;
      isLoading = false;
    });
  }

  void _addComment(String text) async {
    final newComment = Comment(
      adId: widget.adId,
      userName: 'مستخدم تجريبي',
      text: text,
      createdAt: DateTime.now(),
    );

    await CommentService.CommentService.addComment(newComment);

    setState(() {
      comments.add(newComment);
      _controller.clear();
    });
  }

  String timeAgo(DateTime dateTime) {
    final diff = DateTime.now().difference(dateTime);
    if (diff.inMinutes < 1) return 'الآن';
    if (diff.inHours < 1) return '${diff.inMinutes} دقيقة';
    if (diff.inHours < 24) return '${diff.inHours} ساعة';
    return '${diff.inDays} يوم';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('التعليقات'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : comments.isEmpty
                ? const Center(child: Text('لا توجد تعليقات بعد.'))
                : ListView.builder(
                    itemCount: comments.length,
                    padding: const EdgeInsets.all(12),
                    itemBuilder: (context, index) {
                      final comment = comments[index];
                      return Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: const Icon(Icons.account_circle, size: 30),
                          title: Text(
                            comment.userName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(comment.text),
                              const SizedBox(height: 4),
                              Text(
                                timeAgo(comment.createdAt),
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'اكتب تعليقًا...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      isDense: true,
                      contentPadding: const EdgeInsets.all(12),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    final text = _controller.text.trim();
                    if (text.isNotEmpty) _addComment(text);
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Text("نشر"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
