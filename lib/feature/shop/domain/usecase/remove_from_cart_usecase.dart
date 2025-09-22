import 'package:reference1/core/usecase/usecase.dart';
import 'package:reference1/core/util/result.dart';
import 'package:reference1/feature/shop/data/repository/shop_cart_repository.dart';

class RemoveFromCartUseCase implements UseCase<void, String> {
  final ShopCartRepository repo;

  RemoveFromCartUseCase(this.repo);

  @override
  Result<void> call(String productId) => repo.remove(productId);
}
