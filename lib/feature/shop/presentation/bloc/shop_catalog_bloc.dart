import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reference1/feature/shop/domain/usecase/container/shop_usecases.dart';
import 'package:reference1/feature/shop/domain/usecase/get_products_usecase.dart';
import 'package:reference1/feature/shop/presentation/bloc/shop_catalog_event.dart';
import 'package:reference1/feature/shop/presentation/bloc/shop_catalog_state.dart';

class ShopCatalogBloc extends Bloc<ShopCatalogEvent, ShopCatalogState> {
  final ShopUseCases useCases;
  static const _pageSize = 20;

  ShopCatalogBloc(this.useCases) : super(const ShopCatalogState()) {
    on<ShopCatalogFetchEvent>(_onFetched);
    on<ShopCatalogNextPageEvent>(_onNextPage);
  }

  Future<void> _onFetched(
    ShopCatalogFetchEvent e,
    Emitter<ShopCatalogState> emit,
  ) async {
    emit(
      state.copyWith(
        loading: true,
        error: null,
        page: 1,
        hasMore: true,
        items: [],
      ),
    );
    final res = await useCases.getProducts(
      GetProductParams(page: 1, pageSize: 10),
    );
    res.fold(
      (f) => emit(state.copyWith(loading: false, error: f.message)),
      (data) => emit(
        state.copyWith(
          loading: false,
          items: data,
          page: 1,
          hasMore: data.length == _pageSize,
        ),
      ),
    );
  }

  Future<void> _onNextPage(
    ShopCatalogNextPageEvent e,
    Emitter<ShopCatalogState> emit,
  ) async {
    if (state.loadingMore || !state.hasMore) return;
    emit(state.copyWith(loadingMore: true));
    final nextPage = state.page + 1;
    final res = await useCases.getProducts(
      GetProductParams(page: nextPage, pageSize: _pageSize),
    );
    res.fold(
      (f) => emit(state.copyWith(loadingMore: false, error: f.message)),
      (data) => emit(
        state.copyWith(
          loadingMore: false,
          items: [...state.items, ...data],
          page: nextPage,
          hasMore: data.length == _pageSize,
        ),
      ),
    );
  }
}
