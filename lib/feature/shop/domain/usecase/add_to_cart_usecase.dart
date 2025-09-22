import 'package:reference1/core/usecase/usecase.dart';
import 'package:reference1/core/util/result.dart';
import 'package:reference1/feature/shop/data/repository/shop_cart_repository.dart';
import 'package:reference1/feature/shop/domain/entity/shop_product_entity.dart';

class AddToCartUseCase implements UseCase<void, ShopProductEntity> {
  final ShopCartRepository repo;

  AddToCartUseCase(this.repo);

  @override
  Result<void> call(ShopProductEntity product) => repo.add(product);
}
