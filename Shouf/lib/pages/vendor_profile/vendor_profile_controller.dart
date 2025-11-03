
import 'package:get/get.dart';
import 'package:plat/models/vendor.dart';

class VendorProfileController extends GetxController {
  final int? vendorId;

  VendorProfileController({this.vendorId});

  var isLoading = true.obs;
  var vendor = Rxn<VendorModel>();

  @override
  void onInit() {
    super.onInit();
    fetchVendor();
  }

  /// TODO: replace demo data with actual API call
  Future<void> fetchVendor() async {
    try {
      isLoading.value = true;

      // ----- DEMO DATA START -----
      await Future.delayed(const Duration(milliseconds: 700)); // simulate network

      final demo = {
        "id": vendorId ?? 1,
        "user_id": 1,
        "shop_name": "My Shop — Mystic Goods",
        "address": "123 Forest Lane, Amsterdam",
        "description":
        "We sell carefully curated clothing and accessories. Fast shipping, friendly returns.",
        "phone_number": "+31 6 1234 5678",
        "website_url": "https://myshop.example.com",
        "logo": null,
        "business_hours": {
          "mon-fri": "09:00 - 18:00",
          "sat": "10:00 - 16:00",
          "sun": "Closed"
        },
        "social_links": ["https://instagram.com/myshop", "https://facebook.com/myshop"],
        "rating": 4.6,
        "created_at": "2025-09-06T17:15:41.000000Z",
        "updated_at": "2025-09-06T17:15:41.000000Z",
        "user": {
          "id": 1,
          "name": "vendor_user",
          "email": "vendor@example.com",
          "profile_picture": null,
          "is_vendor": true,
        },
        "ads": [
          {
            "id": 1,
            "vendor_id": 1,
            "title": "iPhone 12 Pro Max - Excellent Condition",
            "content": "Immaculate black iPhone 12 Pro Max available...",
            "images": [
              "https://picsum.photos/800/600?random=1",
              "https://picsum.photos/800/600?random=2"
            ],
            "status": "published",
            "views_count": 124,
            "created_at": "2025-09-06T18:21:44.000000Z"
          },
          {
            "id": 2,
            "vendor_id": 1,
            "title": "Limited T-Shirt Collection",
            "content": "Soft cotton t-shirts in multiple colors.",
            "images": ["https://picsum.photos/800/600?random=3"],
            "status": "published",
            "views_count": 89,
            "created_at": "2025-09-05T12:10:00.000Z"
          }
        ],
        "tags": ["clothes", "fashion", "sale"]
      };

      final vendorModel = VendorModel.fromJson(demo);
      // ----- DEMO DATA END -----

      vendor.value = vendorModel;
    } catch (e, st) {
      // handle errors
      Get.snackbar('Error', 'Failed to load vendor: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // placeholder for calling vendor
  void callPhone() {
    final phone = vendor.value?.phoneNumber;
    if (phone == null || phone.isEmpty) {
      Get.snackbar('Info', 'Phone number not available');
      return;
    }
    // TODO: integrate url_launcher to dial phone
    Get.snackbar('Dial', 'Would call $phone');
  }

  void openWebsite() {
    final url = vendor.value?.websiteUrl;
    if (url == null || url.isEmpty) {
      Get.snackbar('Info', 'Website not available');
      return;
    }
    // TODO: use url_launcher to open url
    Get.snackbar('Open', 'Would open $url');
  }
}
