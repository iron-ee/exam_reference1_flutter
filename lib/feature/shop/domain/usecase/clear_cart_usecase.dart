import 'package:reference1/core/usecase/usecase.dart';
import 'package:reference1/core/util/result.dart';
import 'package:reference1/feature/shop/data/repository/shop_cart_repository.dart';

class ClearCartUseCase implements UseCase<void, NoParams> {
  final ShopCartRepository repo;

  ClearCartUseCase(this.repo);

  @override
  Result<void> call(NoParams params) => repo.clear();
}
