import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/entities/product.dart';
import 'package:ecommerce/core/errors/failure.dart';

abstract class WishlistRepository {
  Future<Either<Failure, void>> addProduct(String productId);

  Future<Either<Failure, List<Product>>> getWishlist();

  Future<Either<Failure, void>> removeProduct(String productId);
}
