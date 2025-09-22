import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reference1/feature/shop/domain/entity/shop_product_entity.dart';
import 'package:reference1/feature/shop/presentation/bloc/shop_cart_bloc.dart';
import 'package:reference1/feature/shop/presentation/bloc/shop_cart_event.dart';
import 'package:reference1/feature/shop/presentation/bloc/shop_cart_state.dart';
import 'package:reference1/feature/shop/presentation/bloc/shop_catalog_bloc.dart';
import 'package:reference1/feature/shop/presentation/bloc/shop_catalog_event.dart';
import 'package:reference1/feature/shop/presentation/bloc/shop_catalog_state.dart';
import 'package:reference1/injection_container.dart';

class ShopMainScreen extends StatelessWidget {
  const ShopMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<ShopCatalogBloc>()..add(ShopCatalogFetchEvent()),
        ),
        BlocProvider(
          create: (_) => sl<ShopCartBloc>()..add(ShopCartRequestEvent()),
        ),
      ],
      child: Builder(
        builder: (ctx) => Scaffold(
          appBar: AppBar(
            title: const Text('Shop'),
            actions: [
              IconButton(
                onPressed: () =>
                    ctx.read<ShopCartBloc>().add(ShopCartClearEvent()),
                icon: const Icon(Icons.delete_sweep_outlined),
                tooltip: '장바구니 비우기',
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: BlocSelector<ShopCartBloc, ShopCartState, int>(
                  selector: (s) => s.totalCount,
                  builder: (_, count) => Stack(
                    alignment: Alignment.center,
                    children: [
                      const Icon(Icons.shopping_cart),
                      if (count > 0)
                        Positioned(
                          right: 0,
                          top: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '$count',
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          body: BlocListener<ShopCartBloc, ShopCartState>(
            listenWhen: (p, c) => p.items.length != c.items.length,
            listener: (ctx2, state) {
              ScaffoldMessenger.of(ctx2)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(
                      '장바구니: ${state.totalCount}개, 합계 ${state.totalPrice}원',
                    ),
                  ),
                );
            },
            child: BlocBuilder<ShopCatalogBloc, ShopCatalogState>(
              builder: (ctx3, cat) {
                if (cat.loading && cat.items.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }
                return NotificationListener<ScrollNotification>(
                  onNotification: (n) {
                    if (n.metrics.pixels >= n.metrics.maxScrollExtent - 64 &&
                        !cat.loadingMore &&
                        cat.hasMore) {
                      ctx3.read<ShopCatalogBloc>().add(
                        ShopCatalogNextPageEvent(),
                      );
                    }
                    return false;
                  },
                  child: ListView.builder(
                    itemCount: cat.items.length + (cat.loadingMore ? 1 : 0),
                    itemBuilder: (rowCtx, i) {
                      if (i >= cat.items.length) {
                        return const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        );
                      }
                      final p = cat.items[i];
                      return _ProductTile(p: p);
                    },
                  ),
                );
              },
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.centerRight,
              child: BlocSelector<ShopCartBloc, ShopCartState, int>(
                selector: (s) => s.totalPrice,
                builder: (_, total) => Text(
                  '합계: $total원',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProductTile extends StatelessWidget {
  final ShopProductEntity p;

  const _ProductTile({required this.p});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text('${p.name}  •  ${p.price}원'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.add_shopping_cart),
            onPressed: () =>
                context.read<ShopCartBloc>().add(ShopCartAddItemEvent(p)),
          ),
          IconButton(
            icon: const Icon(Icons.remove_shopping_cart),
            onPressed: () =>
                context.read<ShopCartBloc>().add(ShopCartRemoveItemEvent(p.id)),
          ),
        ],
      ),
    );
  }
}
