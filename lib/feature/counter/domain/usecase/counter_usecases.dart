import '../repository/counter_repository.dart';

/// 초심자 가이드:
/// UseCase(유스케이스)는 우리가 앱에서 할 특정 '행동' 혹은 '기능'을 의미합니다.
/// 사용자(또는 시스템)가 어떤 작업을 수행하고 싶은지에 대한 비즈니스 로직을 나타냅니다.
///
/// - 데이터를 어디서 가져오는지는 Repository에게 맡기고,
/// - UI가 보여줘야 할 데이터만 알맞게 가공하여 넘겨줍니다.

/// [GetCountUseCase]
/// 현재 저장된 카운터 값을 가져오는 아주 단순한 유스케이스입니다.
class GetCountUseCase {
  final CounterRepository repository;

  GetCountUseCase(this.repository);

  /// 클래스 인스턴스 자체를 함수처럼 호출하게 해주는 Dart의 특수한 메서드 [call]입니다.
  /// (예: GetCountUseCase() -> ()가 실행됨)
  Future<int> call() async {
    return await repository.getCount();
  }
}

/// [IncrementUseCase]
/// 카운터 값을 1 증가시키는 행동입니다.
class IncrementUseCase {
  final CounterRepository repository;

  IncrementUseCase(this.repository);

  Future<int> call() async {
    return await repository.increment();
  }
}

/// [DecrementUseCase]
/// 카운터 값을 1 감소시키는 행동입니다.
class DecrementUseCase {
  final CounterRepository repository;

  DecrementUseCase(this.repository);

  Future<int> call() async {
    return await repository.decrement();
  }
}

/// 의존성 주입(DI)이나 다른 클래스에서 관리하기 쉽도록,
/// 위에서 만든 여러 유스케이스들을 하나로 묶어주는 컨테이너 객체입니다.
class CounterUseCases {
  final GetCountUseCase getCount;
  final IncrementUseCase increment;
  final DecrementUseCase decrement;

  const CounterUseCases({
    required this.getCount,
    required this.increment,
    required this.decrement,
  });
}
