import 'package:get_it/get_it.dart';
import 'package:reference1/feature/counter/counter_injection_container.dart';
import 'package:reference1/feature/notice/notice_injection_container.dart';
import 'package:reference1/feature/shop/shop_injection_container.dart';
import 'package:reference1/feature/todo/todo_injection_container.dart';

/// Service Locator 약자 (서비스를 찾아주는 전역 레지스트리)
final sl = GetIt.instance;

Future<void> init() async {
  initCounterDI();
  initTodoDI();
  initNoticeDI();
  initShopDI();
}
