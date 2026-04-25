import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/wishlist/domain/repositories/wishlist_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class RemoveProductFromWishlist {
  final WishlistRepository _repository;

  const RemoveProductFromWishlist(this._repository);

  Future<Either<Failure, void>> call(String productId) =>
      _repository.removeProduct(productId);
}
