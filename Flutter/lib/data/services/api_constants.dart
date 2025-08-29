class ApiConstants {

  // Dùng IP thật của máy tính chạy ASP.NET Core
  // static const sourceImage = 'http://192.168.1.195:5103/';
  static const sourceImage = 'http://172.16.0.110:5103/';
  //ip 66 ho tung mau nha chinh
  // static const String domain = "192.168.1.195";

//ip wifi tầng 1 trường
  static const String domain = "172.16.0.110";

  static const String port = "7245";

  // Base URL
  static String baseUrl = "http://$domain:$port/api";


  // Đường dẫn cụ thể
  static String productUrl = "$baseUrl/product";
  static String categoryUrl = "$baseUrl/category";
  static String orderUrl = "$baseUrl/order";
  static String brandUrl = "$baseUrl/brand";


}
