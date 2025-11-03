import 'package:flutter/material.dart';
import 'package:plat/screens/ad_details_screen.dart.dart';
import 'package:plat/services/like_service.dart';
import 'package:plat/services/save_service.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/ad_model.dart';

class FacebookStyleAdCard extends StatefulWidget {
  final AdModel ad;

  const FacebookStyleAdCard({super.key, required this.ad});

  @override
  State<FacebookStyleAdCard> createState() => _FacebookStyleAdCardState();
}

class _FacebookStyleAdCardState extends State<FacebookStyleAdCard> {
  final LikeService _likeService = LikeService();
  final SaveService _saveService = SaveService();

  bool isLiked = false;
  bool isSaved = false;

  void _launchPhoneCall(String number) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('لا يمكن إجراء الاتصال')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final ad = widget.ad;

    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 👤 معلومات الصفحة
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundImage: AssetImage(ad.pageProfileImage),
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

            const SizedBox(height: 12),

            // 📝 عنوان ووصف الإعلان
            Text(
              ad.title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 6),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => AdDetailsScreen(ad: ad)),
                );
              },
              child: Text(
                ad.description,
                style: const TextStyle(
                  color: Colors.blue,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),

            const SizedBox(height: 10),

            // 📷 صور الإعلان
            if (ad.images.isNotEmpty)
              SizedBox(
                height: 200,
                child: PageView.builder(
                  itemCount: ad.images.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (_) => Dialog(
                            insetPadding: EdgeInsets.zero,
                            backgroundColor: Colors.black,
                            child: GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: InteractiveViewer(
                                child: Center(
                                  child: Image.asset(
                                    ad.images[index],
                                    fit: BoxFit.contain,
                                  ),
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
              ),

            const SizedBox(height: 10),

            // ❤️ أزرار التفاعل (بدون زر التعليق)
            Row(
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

                const Spacer(),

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

                if (ad.contactNumber != null && ad.contactNumber!.isNotEmpty)
                  TextButton.icon(
                    onPressed: () => _launchPhoneCall(ad.contactNumber!),
                    icon: const Icon(Icons.phone, size: 18),
                    label: const Text("اتصل"),
                    style: TextButton.styleFrom(foregroundColor: Colors.blue),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
