import 'package:reference1/feature/shop/domain/entity/shop_product_entity.dart';

abstract class ShopCatalogApi {
  Future<List<ShopProductEntity>> fetch({
    required int page,
    required int pageSize,
  });
}

class ShopCatalogApiImpl implements ShopCatalogApi {
  final List<ShopProductEntity> _all = List.generate(
    50,
    (e) => ShopProductEntity(
      id: '${e + 1}',
      name: 'Item ${e + 1}',
      price: (e + 1) * 100,
    ),
  );

  @override
  Future<List<ShopProductEntity>> fetch({
    required int page,
    required int pageSize,
  }) async {
    await Future.delayed(
      const Duration(milliseconds: 100),
    ); // 실제 api 처럼 데이터 불러오는 체감 주려고 넣은거라 의미없는 동작
    final start = (page - 1) * pageSize;
    if (start >= _all.length) return [];
    final end = (start + pageSize).clamp(0, _all.length);
    return _all.sublist(start, end);
  }
}
