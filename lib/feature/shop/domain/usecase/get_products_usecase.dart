import 'package:reference1/core/usecase/usecase.dart';
import 'package:reference1/core/util/result.dart';
import 'package:reference1/feature/shop/data/repository/shop_catalog_repository.dart';
import 'package:reference1/feature/shop/domain/entity/shop_product_entity.dart';

class GetProductsUseCase
    implements UseCase<List<ShopProductEntity>, GetProductParams> {
  final ShopCatalogRepository repo;

  GetProductsUseCase(this.repo);

  @override
  Result<List<ShopProductEntity>> call(GetProductParams params) =>
      repo.getProducts(page: params.page, pageSize: params.pageSize);
}

class GetProductParams {
  final int page;
  final int pageSize;

  const GetProductParams({this.page = 1, this.pageSize = 10});
}
