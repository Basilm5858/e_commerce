import 'package:dio/dio.dart';
import 'package:e_commerce/models/product_model.dart';

class ProductService {
  static Dio dio = Dio();
  static Future<ProductModel> getproducts() async {
    Response response = await dio.get(
      "https://e-shoppingapi.runasp.net/api/products",
    );
    return ProductModel.fromJson(response.data);
  }
}
