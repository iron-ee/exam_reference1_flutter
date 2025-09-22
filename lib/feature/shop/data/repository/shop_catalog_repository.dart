import 'package:reference1/core/util/result.dart';
import 'package:reference1/feature/shop/domain/entity/shop_product_entity.dart';

abstract class ShopCatalogRepository {
  Result<List<ShopProductEntity>> getProducts({
    required int page,
    required int pageSize,
  });
}
