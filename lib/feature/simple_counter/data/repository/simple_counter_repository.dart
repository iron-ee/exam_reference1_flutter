import '../api/simple_counter_data_source.dart';

// 초심자 가이드:
// Repository(저장소)는 데이터를 가져오는 출처(DataSource)들을 관리합니다.
// 조금 전(Counter 예제)에는 추상 인터페이스와 구현체(Impl)를 분리하여 Clean Architecture 형태를 띄었으나,
// 이 버전에선 학습 곡선을 낮추기 위해 직접 데이터 소스(DataSource)를 호출하는 하나의 클래스로 만들었습니다.

class SimpleCounterRepository {
  // 실제 데이터를 어디서 가져올지 알기 위해 DataSource를 가지고 있습니다.
  final SimpleCounterDataSource dataSource;

  SimpleCounterRepository(this.dataSource);

  Future<int> getCount() async {
    return await dataSource.getCount();
  }

  Future<int> increment() async {
    return await dataSource.increment();
  }

  Future<int> decrement() async {
    return await dataSource.decrement();
  }
}
