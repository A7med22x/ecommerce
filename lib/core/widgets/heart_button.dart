import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:ecommerce/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HeartButton extends StatefulWidget {
  final String productId;

  const HeartButton({required this.productId});

  @override
  State<HeartButton> createState() => _HeartButtonState();
}

class _HeartButtonState extends State<HeartButton> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<WishlistCubit>();
    final isClicked = cubit.isInWishlist(widget.productId);

    return InkWell(
      customBorder: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      onTap: () {
        if (isClicked) {
          cubit.removeProduct(widget.productId);
        } else {
          cubit.addProduct(widget.productId);
        }
      },
      child: Material(
        color: ColorManager.white,
        elevation: 5,
        shape: const StadiumBorder(),
        shadowColor: ColorManager.black,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: ImageIcon(
            AssetImage(
              isClicked ? IconsAssets.clickedHeart : IconsAssets.heart,
            ),
            color: ColorManager.primary,
          ),
        ),
      ),
    );
  }
}
