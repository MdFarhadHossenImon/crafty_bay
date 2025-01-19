class Urls {
  static const String baseUrl = 'https://ecommerce-api.codesilicon.com/api';
  static  String emailVerify(String email) {
    return '$baseUrl/UserLogin/$email';
  }

  static  String otpVerify(String email, String otp) {
    return '$baseUrl/VerifyLogin/$email/$otp';
  }

  static String readProfile = '$baseUrl/ReadProfile';
  static String createProfile = '$baseUrl/CreateProfile';
  static String bannerListUrl = '$baseUrl/ListProductSlider';
  static String categoryListUrl = '$baseUrl/CategoryList';

  static  String productListByRemarkUrl(String remark) =>
   '$baseUrl/ListProductByRemark/$remark';
  static  String productListByCategoryUrl(int categoryId) =>
      '$baseUrl/ListProductByCategory/$categoryId';

  static  String productDetailsUrl(int productId) =>
      '$baseUrl/ProductDetailsById/$productId';
  }

