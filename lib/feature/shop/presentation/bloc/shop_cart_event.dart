import 'package:equatable/equatable.dart';
import 'package:reference1/feature/shop/domain/entity/shop_product_entity.dart';

abstract class ShopCartEvent extends Equatable {
  const ShopCartEvent();

  @override
  List<Object?> get props => [];
}

class ShopCartRequestEvent extends ShopCartEvent {}

class ShopCartAddItemEvent extends ShopCartEvent {
  final ShopProductEntity product;

  const ShopCartAddItemEvent(this.product);

  @override
  List<Object?> get props => [product];
}

class ShopCartRemoveItemEvent extends ShopCartEvent {
  final String productId;

  const ShopCartRemoveItemEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}

class ShopCartClearEvent extends ShopCartEvent {}
