import 'package:equatable/equatable.dart';
import 'package:reference1/feature/shop/domain/entity/shop_product_entity.dart';

class ShopCartState extends Equatable {
  final List<ShopProductEntity> items;
  final String? error; // 간단 에러 메시지

  const ShopCartState({this.items = const [], this.error});

  int get totalCount => items.length;

  int get totalPrice => items.fold(0, (sum, e) => sum + e.price);

  ShopCartState copyWith({List<ShopProductEntity>? items, String? error}) =>
      ShopCartState(items: items ?? this.items, error: error);

  @override
  List<Object?> get props => [items, error];
}
