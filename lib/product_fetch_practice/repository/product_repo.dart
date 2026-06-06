import 'package:dio/dio.dart';
import 'package:riverpod_tutorial/product_fetch_practice/provider/product_model.dart';

class ProductRepo {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://dummyjson.com",
      connectTimeout: Duration(seconds: 10),
      sendTimeout: Duration(seconds: 10),
    ),
  );

  Future<ProductResponse?> getProduct() async {
    try {
      Response response = await dio.get("/products");
      if (response.data != null) {
        return ProductResponse.fromJson(response.data);
      }
      return null;
    } catch (e) {
      throw Exception('Some error occured: $e');
    }
  }
}
