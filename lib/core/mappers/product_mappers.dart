import 'package:ecommerce/core/entities/product.dart';
import 'package:ecommerce/core/models/product_model.dart';

extension ProductMapper on ProductModel {
  Product get toEntity => Product(
    sold: sold,
    imagesURL: imagesURL,
    ratingsQuantity: ratingsQuantity,
    id: id,
    title: title,
    description: description,
    quantity: quantity,
    price: price,
    imageCoverURL: imageCoverURL,
    ratingsAverage: ratingsAverage,
    priceAfterDiscount: priceAfterDiscount,
  );
}
