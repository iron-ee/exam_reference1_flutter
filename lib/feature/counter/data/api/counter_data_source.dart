abstract class CounterDataSource {
  /// 현재 카운터 값을 가져옵니다.
  Future<int> getCount();

  /// 카운터 값을 1 증가시킵니다.
  Future<int> increment();

  /// 카운터 값을 1 감소시킵니다.
  Future<int> decrement();
}

/// [CounterDataSource]의 실제 구현체입니다.
/// 프로젝트에서는 주로 이 부분에 서버 API 통신이나 로컬 데이터베이스(SQLite 등) 연동 로직이 들어갑니다.
/// 이 예제에서는 카운터 상태 관리를 아주 쉽게 이해할 수 있도록 로컬 변수로 상태를 흉내냅니다.
class CounterLocalDataSourceImpl implements CounterDataSource {
  int _count = 0;

  @override
  Future<int> getCount() async {
    // 서버 통신이라고 가정하고 약간의 지연 시간을 줄 수 있습니다. (주석 처리)
    // await Future.delayed(const Duration(milliseconds: 500));
    return _count;
  }

  @override
  Future<int> increment() async {
    _count++;
    return _count;
  }

  @override
  Future<int> decrement() async {
    _count--;
    return _count;
  }
}
