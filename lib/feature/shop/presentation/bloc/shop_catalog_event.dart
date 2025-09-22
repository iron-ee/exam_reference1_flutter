import 'package:equatable/equatable.dart';

abstract class ShopCatalogEvent extends Equatable {
  const ShopCatalogEvent();

  @override
  List<Object?> get props => [];
}

class ShopCatalogFetchEvent extends ShopCatalogEvent {}

class ShopCatalogNextPageEvent extends ShopCatalogEvent {}
