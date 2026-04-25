import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/entities/product.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/core/mappers/product_mappers.dart';
import 'package:ecommerce/features/wishlist/data/data_sources/remote/wishlist_remote_data_source.dart';
import 'package:ecommerce/features/wishlist/domain/repositories/wishlist_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: WishlistRepository)
class WishlistRepositoryImpl implements WishlistRepository {
  final WishlistRemoteDataSource _dataSource;

  const WishlistRepositoryImpl(this._dataSource);
  @override
  Future<Either<Failure, void>> addProduct(String productId) async {
    try {
      await _dataSource.addProduct(productId);
      return const Right(null);
    } on RemoteException catch (exception) {
      return Left(Failure(exception.message));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getWishlist() async {
    try {
      final response = await _dataSource.getWishlist();
      final products = response.products
          .map((productModel) => productModel.toEntity)
          .toList();
      return Right(products);
    } on RemoteException catch (exception) {
      return Left(Failure(exception.message));
    }
  }

  @override
  Future<Either<Failure, void>> removeProduct(String productId) async {
    try {
      await _dataSource.removeProduct(productId);
      return const Right(null);
    } on RemoteException catch (exception) {
      return Left(Failure(exception.message));
    }
  }
}
