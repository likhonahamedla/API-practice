class Url {
  static String baseUrl = 'http://35.73.30.144:2008/api/v1';
  static String productUrl = '$baseUrl/ReadProduct';
  static String createProduct = '$baseUrl/CreateProduct';
  static String deleteProductUrl(String id) => '$baseUrl/DeleteProduct/${id}';
  static String updateProduct(String id) => '$baseUrl/UpdateProduct/${id}';
}
