import 'package:flutter/material.dart';
import 'package:plat/services/like_service.dart';
import 'package:plat/services/save_service.dart';
import '../models/ad_model.dart';
import 'package:url_launcher/url_launcher.dart';

class AdDetailsScreen extends StatefulWidget {
  final AdModel ad;

  const AdDetailsScreen({super.key, required this.ad});

  @override
  State<AdDetailsScreen> createState() => _AdDetailsScreenState();
}

class _AdDetailsScreenState extends State<AdDetailsScreen> {
  final LikeService _likeService = LikeService();
  final SaveService _saveService = SaveService();

  bool isLiked = false;
  bool isSaved = false;
  int _currentImageIndex = 0;
  void _launchPhoneCall(String number) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("لا يمكن إجراء المكالمة")));
    }
  }

  void _showFullImage(String imagePath) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.black,
        insetPadding: EdgeInsets.zero,
        child: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: InteractiveViewer(
            child: Center(child: Image.asset(imagePath, fit: BoxFit.contain)),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ad = widget.ad;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text("تفاصيل الإعلان"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 👤 البروفايل
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage(ad.pageProfileImage),
                  radius: 20,
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ad.pageName,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const Text(
                      "منذ 3 ساعات",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 📝 العنوان والوصف
            Text(
              ad.title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(ad.description, style: const TextStyle(fontSize: 16)),

            const SizedBox(height: 16),

            if (ad.images.isNotEmpty)
              SizedBox(
                height: screenHeight * 0.28,
                child: Stack(
                  children: [
                    PageView.builder(
                      itemCount: ad.images.length,
                      onPageChanged: (index) {
                        setState(() {
                          _currentImageIndex = index;
                        });
                      },
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (_) => Dialog(
                                backgroundColor: Colors.black,
                                insetPadding: EdgeInsets.zero,
                                child: InteractiveViewer(
                                  child: Center(
                                    child: Image.asset(
                                      ad.images[index],
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              ad.images[index],
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      },
                    ),

                    // 🔢 مؤشر عدد الصور (مثل: 1/3)
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${_currentImageIndex + 1}/${ad.images.length}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 20),

            // ❤️ 🔘 أزرار التفاعل
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    IconButton(
                      onPressed: () async {
                        final success = await _likeService.likeAd(widget.ad.id);
                        if (success) {
                          setState(() => isLiked = !isLiked);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('فشل إرسال الإعجاب')),
                          );
                        }
                      },
                      icon: Icon(
                        isLiked ? Icons.favorite : Icons.favorite_border,
                        color: isLiked ? Colors.red : Colors.black,
                      ),
                    ),
                    const Text("أحببته"),
                  ],
                ),

                /* Column(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CommentsScreen(adId: ad.id),
                          ),
                        );
                      },
                      icon: const Icon(Icons.comment_outlined),
                    ),
                    const Text("تعليق"),
                  ],
                ),*/
                Column(
                  children: [
                    IconButton(
                      onPressed: () async {
                        final success = await _saveService.saveAd(widget.ad.id);
                        if (success) {
                          setState(() => isSaved = !isSaved);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('فشل حفظ الإعلان')),
                          );
                        }
                      },
                      icon: Icon(
                        isSaved ? Icons.bookmark : Icons.bookmark_border,
                        color: isSaved ? Colors.blue : Colors.black,
                      ),
                    ),
                    const Text("حفظ"),
                  ],
                ),
                if (ad.contactNumber != null && ad.contactNumber!.isNotEmpty)
                  Column(
                    children: [
                      IconButton(
                        onPressed: () => _launchPhoneCall(ad.contactNumber!),
                        icon: const Icon(Icons.phone, color: Colors.blue),
                      ),
                      const Text("اتصال"),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
