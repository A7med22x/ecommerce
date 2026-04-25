import 'package:ecommerce/features/wishlist/data/models/wishlist_response.dart';

abstract class WishlistRemoteDataSource {
  Future<void> addProduct(String productId);

  Future<WishlistResponse> getWishlist();

  Future<void> removeProduct(String productId);
}
