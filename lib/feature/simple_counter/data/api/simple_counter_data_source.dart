// 초심자 가이드:
// DataSource는 통신 수단(API 반환값 리스트, 로컬 DB 등)을 직접적으로 다루는 곳입니다.
// 이 심플 예제에서는 복잡한 인터페이스(추상화) 과정을 생략하고, 바로 실제 클래스로 작성해 직관성을 높였습니다.

class SimpleCounterDataSource {
  int _count = 0;

  Future<int> getCount() async {
    // 서버에서 데이터를 가져온다고 가정합니다.
    return _count;
  }

  Future<int> increment() async {
    _count++;
    return _count;
  }

  Future<int> decrement() async {
    _count--;
    return _count;
  }
}
