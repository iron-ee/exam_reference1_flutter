import 'package:reference1/feature/shop/domain/entity/shop_product_entity.dart';

abstract class ShopCartApi {
  Future<List<ShopProductEntity>> all();
  Future<void> add(ShopProductEntity product);
  Future<void> remove(String id);
  Future<void> clear();
}

class ShopCartApiImpl implements ShopCartApi {
  final List<ShopProductEntity> _items = [];

  @override
  Future<List<ShopProductEntity>> all() async => List.unmodifiable(_items);

  @override
  Future<void> add(ShopProductEntity product) async => _items.add(product);

  @override
  Future<void> remove(String id) async {
    _items.removeWhere((e) => e.id == id);
  }

  @override
  Future<void> clear() async => _items.clear();
}
