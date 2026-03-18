import 'package:ecommerce/features/products/data/models/product_response.dart';

abstract class ProductsRemoteDataSource {
  Future<ProductResponse> getProducts({String? categoryId});
}
