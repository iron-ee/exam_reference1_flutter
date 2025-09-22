import 'package:reference1/feature/shop/domain/usecase/add_to_cart_usecase.dart';
import 'package:reference1/feature/shop/domain/usecase/clear_cart_usecase.dart';
import 'package:reference1/feature/shop/domain/usecase/get_products_usecase.dart';
import 'package:reference1/feature/shop/domain/usecase/remove_from_cart_usecase.dart';

class ShopUseCases {
  final GetProductsUseCase getProducts;
  final AddToCartUseCase addToCart;
  final RemoveFromCartUseCase removeFromCart;
  final ClearCartUseCase clearCartUseCase;

  ShopUseCases({
    required this.getProducts,
    required this.addToCart,
    required this.removeFromCart,
    required this.clearCartUseCase,
  });
}
