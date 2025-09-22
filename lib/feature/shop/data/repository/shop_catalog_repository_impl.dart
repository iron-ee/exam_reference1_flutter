import 'package:reference1/core/error/failures.dart';
import 'package:reference1/core/util/result.dart';
import 'package:reference1/feature/shop/data/api/shop_catalog_api.dart';
import 'package:reference1/feature/shop/data/repository/shop_catalog_repository.dart';
import 'package:reference1/feature/shop/domain/entity/shop_product_entity.dart';

class ShopCatalogRepositoryImpl implements ShopCatalogRepository {
  final ShopCatalogApi api;

  ShopCatalogRepositoryImpl(this.api);

  @override
  Result<List<ShopProductEntity>> getProducts({
    required int page,
    required int pageSize,
  }) async {
    try {
      final result = await api.fetch(page: page, pageSize: pageSize);
      return ok(result);
    } catch (e) {
      return err(StorageFailure(message: '불러오기 실패'));
    }
  }
}
