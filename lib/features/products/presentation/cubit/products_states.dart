import 'package:ecommerce/features/products/domain/entities/product.dart';

abstract class ProductsState {}

class ProductsInitial extends ProductsState {}

class GetProductsLoading extends ProductsState {}

class GetroductsSuccess extends ProductsState {
  final List<Product> products;

  GetroductsSuccess(this.products);
}

class GetProductsError extends ProductsState {
  final String message;

  GetProductsError(this.message);
}

class ProductQuantityChanged extends ProductsState{}
