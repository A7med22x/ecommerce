import 'package:ecommerce/core/resources/values_manager.dart';
import 'package:ecommerce/core/utils/ui_utils.dart';
import 'package:ecommerce/core/widgets/error_indicator.dart';
import 'package:ecommerce/core/widgets/loading_indicator.dart';
import 'package:ecommerce/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:ecommerce/features/cart/presentation/cubit/cart_states.dart';
import 'package:ecommerce/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:ecommerce/features/wishlist/presentation/cubit/wishlist_states.dart';
import 'package:ecommerce/features/wishlist/presentation/widgets/wishlist_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WishlistTab extends StatefulWidget {
  const WishlistTab();

  @override
  State<WishlistTab> createState() => _WishlistTabState();
}

class _WishlistTabState extends State<WishlistTab> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<CartCubit, CartState>(
      listener: (_, state) {
        if (state is AddProductToCartLoading) {
          UIUtils.showLoading(context);
        } else if (state is AddProductToCartError) {
          UIUtils.hideLoading(context);
          UIUtils.showMessage(state.message);
        } else if (state is AddProductToCartSuccess) {
          UIUtils.hideLoading(context);
          UIUtils.showMessage('Product added to cart successfully');
        }
      },
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Sizes.s14.w,
          vertical: Sizes.s10.h,
        ),
        child: BlocConsumer<WishlistCubit, WishlistState>(
          listener: (BuildContext context, WishlistState state) {
            if (state is RemoveProductFromWishlistLoading) {
              UIUtils.showLoading(context);
            } else if (state is RemoveProductFromWishlistSuccess) {
              UIUtils.hideLoading(context);
            } else if (state is RemoveProductFromWishlistError) {
              UIUtils.hideLoading(context);
              UIUtils.showMessage(state.message);
            }
          },
          builder: (_, state) {
            if (state is GetWishlistLoading) {
              return const LoadingIndicator();
            } else if (state is GetWishlistError) {
              return ErrorIndicator(state.message);
            } else {
              final favoriteProducts = context.watch<WishlistCubit>().wishlist;
              if (favoriteProducts.isEmpty) {
                return const ErrorIndicator('Your wishlist is empty');
              } else {
                return ListView.builder(
                  itemCount: favoriteProducts.length,
                  itemBuilder: (_, index) => Padding(
                    padding: EdgeInsets.symmetric(vertical: Sizes.s12.h),
                    child: WishlistItem(product: favoriteProducts[index]),
                  ),
                );
              }
            }
          },
        ),
      ),
    );
  }
}
