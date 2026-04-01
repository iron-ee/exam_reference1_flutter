// 초심자 가이드:
// 화면(UI)에 띄워줄 데이터 '모음'입니다.

class SimpleCounterState {
  final int count;
  final bool isLoading;

  const SimpleCounterState({this.count = 0, this.isLoading = false});

  // 상태를 업데이트할 때는 무조건 기존 상태(State)를 복제(copyWith)해서
  // 새로 만들어줘야 Flutter 화면 갱신이 원활히 동작합니다.
  SimpleCounterState copyWith({int? count, bool? isLoading}) {
    return SimpleCounterState(
      count: count ?? this.count,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
