/// 데이터 계층(Data Layer)과 도메인 계층(Domain Layer)을 연결해주는 인터페이스입니다.
/// 비즈니스 로직(UseCase)에서는 이 인터페이스만 바라보고 코드를 작성하며,
/// 실제 데이터를 어디서(서버/로컬) 가져올지는 몰라도 됩니다.
abstract class CounterRepository {
  /// 현재 카운터 값을 획득합니다.
  Future<int> getCount();

  /// 카운터 값을 1 증가시킵니다.
  Future<int> increment();

  /// 카운터 값을 1 감소시킵니다.
  Future<int> decrement();
}
