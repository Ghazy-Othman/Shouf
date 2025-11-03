//
//
//
class ApiConstant {
  ///
  static const String baseUrl = '';

  /// User
  static const String register = "$baseUrl/users/auth/register";
  static const String login = "$baseUrl/users/auth/login";
  static const String logout = "$baseUrl/users/auth/logout";
  static const String me = "$baseUrl/users/auth/me";

  /// Products
  static const String products = "$baseUrl/products";
  static const String storeProduct = "$baseUrl/products";
  static String productById(int id) => "$baseUrl/products/$id";
  static String updateProduct(int id) => "$baseUrl/products/$id";
  static String deleteProduct(int id) => "$baseUrl/products/$id";

  /// Orders
  static String publishOrder(int orderId,int vendorId) => "$baseUrl/vendors/$vendorId/orders/$orderId/publish";
  static String getAllOrders(int vendorId) => "$baseUrl/vendors/$vendorId/orders" ;
  static String getOrderDetails(int orderId) => "$baseUrl/orders/$orderId" ;

  /// Delivery Requests
  static String updateDeliveryRequestStatus(int id) => "$baseUrl/delivery-requests/$id/status";
  static String getAllDeliveryRequests(int vendorId) => "$baseUrl/delivery-requests/vendor/$vendorId";

  /// Analytics
  static String vendorAnalytics(int vendorId) => "$baseUrl/vendors/$vendorId/analytics" ;

}
