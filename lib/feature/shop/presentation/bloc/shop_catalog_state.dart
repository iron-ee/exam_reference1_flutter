import 'package:equatable/equatable.dart';
import 'package:reference1/feature/shop/domain/entity/shop_product_entity.dart';

class ShopCatalogState extends Equatable {
  final List<ShopProductEntity> items;
  final bool loading;
  final bool loadingMore;
  final bool hasMore;
  final int page;
  final String? error;

  const ShopCatalogState({
    this.items = const [],
    this.loading = false,
    this.loadingMore = false,
    this.hasMore = true,
    this.page = 1,
    this.error,
  });

  ShopCatalogState copyWith({
    List<ShopProductEntity>? items,
    bool? loading,
    bool? loadingMore,
    bool? hasMore,
    int? page,
    String? error,
  }) {
    return ShopCatalogState(
      items: items ?? this.items,
      loading: loading ?? this.loading,
      loadingMore: loadingMore ?? this.loadingMore,
      hasMore: hasMore ?? this.hasMore,
      page: page ?? this.page,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    items,
    loading,
    loadingMore,
    hasMore,
    page,
    error,
  ];
}
