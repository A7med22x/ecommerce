import 'package:dio/dio.dart';
import 'package:ecommerce/core/constants.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/features/wishlist/data/data_sources/remote/wishlist_remote_data_source.dart';
import 'package:ecommerce/features/wishlist/data/models/wishlist_response.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: WishlistRemoteDataSource)
class WishlistAPIRemoteDataSource implements WishlistRemoteDataSource {
  final Dio _dio;

  const WishlistAPIRemoteDataSource(this._dio);

  @override
  Future<void> addProduct(String productId) async {
    try {
      await _dio.post(
        APIConstants.wishlistEndpoint,
        data: {'productId': productId},
      );
    } catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data['message'];
      }
      throw RemoteException(message ?? 'Failed to add product to wishlist');
    }
  }

  @override
  Future<WishlistResponse> getWishlist() async {
    try {
      final response = await _dio.get(APIConstants.wishlistEndpoint);
      return WishlistResponse.fromJson(response.data);
    } catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data['message'];
      }
      throw RemoteException(message ?? 'Failed to get wishlist');
    }
  }

  @override
  Future<void> removeProduct(String productId) async {
    try {
      await _dio.delete(
        '${APIConstants.wishlistEndpoint}/$productId',
      );
    } catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data['message'];
      }
      throw RemoteException(message ?? 'Failed to remove product from wishlist');
    }
  }
}
