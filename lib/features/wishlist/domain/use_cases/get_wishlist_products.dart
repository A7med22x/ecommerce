import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/entities/product.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/wishlist/domain/repositories/wishlist_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetWishlistProducts {
  final WishlistRepository _repository;

  const GetWishlistProducts(this._repository);

  Future<Either<Failure, List<Product>>> call() =>
      _repository.getWishlist();
}
