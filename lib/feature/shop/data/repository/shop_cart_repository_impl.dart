import 'package:reference1/core/error/failures.dart';
import 'package:reference1/core/util/result.dart';
import 'package:reference1/feature/shop/data/api/shop_cart_api.dart';
import 'package:reference1/feature/shop/data/repository/shop_cart_repository.dart';
import 'package:reference1/feature/shop/domain/entity/shop_product_entity.dart';

class ShopCartRepositoryImpl implements ShopCartRepository {
  final ShopCartApi api;

  ShopCartRepositoryImpl(this.api);

  @override
  Result<List<ShopProductEntity>> items() async {
    try {
      final result = await api.all();
      return ok(result);
    } catch (e) {
      return err(StorageFailure(message: '장바구니 조회 실패'));
    }
  }

  @override
  Result<void> add(ShopProductEntity product) async {
    try {
      final result = await api.add(product);
      return ok(result);
    } catch (e) {
      return err(ValidationFailure(message: '장바구니 추가 실패'));
    }
  }

  @override
  Result<void> remove(String productId) async {
    try {
      final result = await api.remove(productId);
      return ok(result);
    } catch (e) {
      return err(StorageFailure(message: '장바구니 상품 삭제 실패'));
    }
  }

  @override
  Result<void> clear() async {
    try {
      final result = await api.clear();
      return ok(result);
    } catch (e) {
      return err(StorageFailure(message: '장바구니 초기화 실패'));
    }
  }
}
