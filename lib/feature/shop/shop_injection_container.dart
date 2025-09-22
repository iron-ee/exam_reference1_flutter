import 'package:reference1/feature/shop/data/api/shop_cart_api.dart';
import 'package:reference1/feature/shop/data/api/shop_catalog_api.dart';
import 'package:reference1/feature/shop/data/repository/shop_cart_repository.dart';
import 'package:reference1/feature/shop/data/repository/shop_cart_repository_impl.dart';
import 'package:reference1/feature/shop/data/repository/shop_catalog_repository.dart';
import 'package:reference1/feature/shop/data/repository/shop_catalog_repository_impl.dart';
import 'package:reference1/feature/shop/domain/usecase/add_to_cart_usecase.dart';
import 'package:reference1/feature/shop/domain/usecase/clear_cart_usecase.dart';
import 'package:reference1/feature/shop/domain/usecase/container/shop_usecases.dart';
import 'package:reference1/feature/shop/domain/usecase/get_products_usecase.dart';
import 'package:reference1/feature/shop/domain/usecase/remove_from_cart_usecase.dart';
import 'package:reference1/feature/shop/presentation/bloc/shop_cart_bloc.dart';
import 'package:reference1/feature/shop/presentation/bloc/shop_catalog_bloc.dart';
import 'package:reference1/injection_container.dart';

void initShopDI() {
  /// Data - API Service
  sl.registerLazySingleton<ShopCartApi>(() => ShopCartApiImpl());
  sl.registerLazySingleton<ShopCatalogApi>(() => ShopCatalogApiImpl());

  /// Data <-> Domain - Repository
  sl.registerLazySingleton<ShopCartRepository>(
    () => ShopCartRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<ShopCatalogRepository>(
    () => ShopCatalogRepositoryImpl(sl()),
  );

  /// Domain - UseCase
  sl.registerFactory(() => GetProductsUseCase(sl()));
  sl.registerFactory(() => AddToCartUseCase(sl()));
  sl.registerFactory(() => RemoveFromCartUseCase(sl()));
  sl.registerFactory(() => ClearCartUseCase(sl()));

  /// Domain - UseCases
  sl.registerLazySingleton(
    () => ShopUseCases(
      getProducts: sl(),
      addToCart: sl(),
      removeFromCart: sl(),
      clearCartUseCase: sl(),
    ),
  );

  /// Presentation - BLoC
  sl.registerFactory(() => ShopCatalogBloc(sl()));
  sl.registerFactory(() => ShopCartBloc(useCases: sl()));
}
