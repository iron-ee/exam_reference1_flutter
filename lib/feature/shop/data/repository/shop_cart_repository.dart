import 'package:reference1/core/util/result.dart';
import 'package:reference1/feature/shop/domain/entity/shop_product_entity.dart';

abstract class ShopCartRepository {
  Result<List<ShopProductEntity>> items();
  Result<void> add(ShopProductEntity product);
  Result<void> remove(String productId);
  Result<void> clear();
}
