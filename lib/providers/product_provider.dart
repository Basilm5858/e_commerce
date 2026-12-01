import 'package:e_commerce/models/product_model.dart';
import 'package:e_commerce/services/product_service.dart';
import 'package:flutter/foundation.dart';

class ProductProvider extends ChangeNotifier {
  ProductModel? model;
  Future<void> getProducts() async {
    model = await ProductService.getproducts();
    notifyListeners();
  }
}
