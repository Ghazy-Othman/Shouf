//
//
//
class ApiConstants {
  ///
  static const String baseUrl = "http://192.168.43.61:8000/api/v1";

  // ======================
  // Users / Auth
  // ======================
  static const String register = "$baseUrl/users/auth/register";
  static const String login = "$baseUrl/users/auth/login";
  static const String forgetPassword = "$baseUrl/users/auth/forget-password";
  static const String resetPassword = "$baseUrl/users/auth/reset-password";
  static const String logout = "$baseUrl/users/auth/logout";

  // ======================
  // Vendor
  // ======================
  static const String vendorBase = "$baseUrl/vendors";
  static const String vendorCreate = vendorBase; // POST /vendors
  static const String vendorUpdate = vendorBase; // PUT /vendors

  //
  static const String vendorGetTags = "$baseUrl/vendors/tags"; // GET
  static const String vendorAddTags = "$baseUrl/vendors/tags/add"; // POST
  static const String vendorUpdateTags = "$baseUrl/vendors/tags/update"; // PUT
  static const String vendorRemoveTags =
      "$baseUrl/vendors/tags/delete"; // DELETE

  // ======================
  // Tags
  // ======================
  static const String tagsList = "$baseUrl/tags"; // GET
  static const String tagsCreate = "$baseUrl/tags"; // POST

  // ======================
  // Ads
  // ======================
  static const String adsList = "$baseUrl/ads";
  static const String addAd = adsList;

  //
  static String adShow(String adId) => "$baseUrl/ads/$adId";

  static String adUpdate(String adId) => "$baseUrl/ads/$adId";

  static String adDelete(String adId) => "$baseUrl/ads/$adId";

  // ======================
  // AI endpoints (Gemini / tag checks)
  // ======================
  static const String aiImproveAd = "$baseUrl/ai/improve-ad";
  static const String aiSuggestNewTag = "$baseUrl/ai/suggest-new-tag";
  static const String aiCheckTag = "$baseUrl/ai/check-tag";

  static const String notifications = "$baseUrl/notifications";
}
