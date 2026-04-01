import '../../domain/repository/counter_repository.dart';
import '../api/counter_data_source.dart';

/// [CounterRepository] 인터페이스의 실제 구현체입니다.
/// 생성자를 통해 주입받은 DataSource(데이터를 가져오는 곳)를 사용하여 데이터를 조작합니다.
///
/// 클린 아키텍처에서는 저장소(Repository)가 여러 데이터 소스(Local DB, Remote API 등) 중
/// 어느 것을 사용할지 판단하고 데이터를 가공해 도메인 계층에 전달하는 역할을 합니다.
class CounterRepositoryImpl implements CounterRepository {
  final CounterDataSource dataSource;

  CounterRepositoryImpl(this.dataSource);

  @override
  Future<int> getCount() async {
    return await dataSource.getCount();
  }

  @override
  Future<int> increment() async {
    return await dataSource.increment();
  }

  @override
  Future<int> decrement() async {
    return await dataSource.decrement();
  }
}
