import 'package:ecommerce/core/entities/product.dart';
import 'package:ecommerce/features/wishlist/domain/use_cases/add_product_to_wishlist.dart';
import 'package:ecommerce/features/wishlist/domain/use_cases/get_wishlist_products.dart';
import 'package:ecommerce/features/wishlist/domain/use_cases/remove_product_from_wishlist.dart';
import 'package:ecommerce/features/wishlist/presentation/cubit/wishlist_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class WishlistCubit extends Cubit<WishlistState> {
  final GetWishlistProducts _getWishlist;
  final AddProductToWishlist _addProduct;
  final RemoveProductFromWishlist _removeProduct;

  List<Product> wishlist = [];
  bool isInWishlist(String id) {
    return wishlist.any((p) => p.id == id);
  }

  WishlistCubit(this._getWishlist, this._addProduct, this._removeProduct)
    : super(WishlistInitial());

  Future<void> getWishlist() async {
    emit(GetWishlistLoading());

    final result = await _getWishlist();

    result.fold((failure) => emit(GetWishlistError(failure.message)), (
      products,
    ) {
      wishlist = products;
      emit(GetWishlistSuccess(products));
    });
  }

  Future<void> addProduct(String productId) async {
    final result = await _addProduct(productId);

    result.fold((failure) => emit(AddProductToWishlistError(failure.message)), (
      _,
    ) {
      getWishlist();
    });
  }

  Future<void> removeProduct(String productId) async {
    final result = await _removeProduct(productId);

    result.fold(
      (failure) => emit(RemoveProductFromWishlistError(failure.message)),
      (_) {
        getWishlist();
      },
    );
  }
}
