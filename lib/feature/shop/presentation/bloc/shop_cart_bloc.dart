import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reference1/core/usecase/usecase.dart';
import 'package:reference1/feature/shop/domain/usecase/container/shop_usecases.dart';
import 'package:reference1/feature/shop/domain/usecase/get_products_usecase.dart';
import 'package:reference1/feature/shop/presentation/bloc/shop_cart_event.dart';
import 'package:reference1/feature/shop/presentation/bloc/shop_cart_state.dart';

class ShopCartBloc extends Bloc<ShopCartEvent, ShopCartState> {
  final ShopUseCases useCases;

  ShopCartBloc({required this.useCases}) : super(const ShopCartState()) {
    on<ShopCartRequestEvent>(_onRequested);
    on<ShopCartAddItemEvent>(_onAdded);
    on<ShopCartRemoveItemEvent>(_onRemoved);
    on<ShopCartClearEvent>(_onCleared);
  }

  Future<void> _reload(Emitter<ShopCartState> emit) async {
    final itemsRes = await useCases.getProducts(GetProductParams());
    itemsRes.fold(
      (f) => emit(state.copyWith(error: f.message)),
      (items) => emit(state.copyWith(items: items, error: null)),
    );
  }

  Future<void> _onRequested(
    ShopCartRequestEvent e,
    Emitter<ShopCartState> emit,
  ) async {
    await _reload(emit);
  }

  Future<void> _onAdded(
    ShopCartAddItemEvent e,
    Emitter<ShopCartState> emit,
  ) async {
    final res = await useCases.addToCart(e.product);
    res.fold((f) => emit(state.copyWith(error: f.message)), (_) {});
    if (res.isRight()) {
      await _reload(emit);
    }
  }

  Future<void> _onRemoved(
    ShopCartRemoveItemEvent e,
    Emitter<ShopCartState> emit,
  ) async {
    final res = await useCases.removeFromCart(e.productId);
    res.fold((f) => emit(state.copyWith(error: f.message)), (_) {});
    if (res.isRight()) {
      await _reload(emit);
    }
  }

  Future<void> _onCleared(
    ShopCartClearEvent e,
    Emitter<ShopCartState> emit,
  ) async {
    final res = await useCases.clearCartUseCase(NoParams());
    res.fold(
      (f) => emit(state.copyWith(error: f.message)),
      (_) => emit(state.copyWith(items: const [], error: null)),
    );
  }
}
