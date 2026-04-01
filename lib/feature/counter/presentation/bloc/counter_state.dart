// 초심자 가이드:
// State(상태)는 사용자가 보는 화면(UI)의 형태를 결정짓는 데이터들의 묶음입니다.
// 카운터 화면을 그리기 위해서는 상태로 '현재 카운트 숫자'와 '로딩 여부'를 가지고 있도록 설계했습니다.

class CounterState {
  /// 화면에 표시할 카운터의 숫자입니다.
  final int count;

  /// 서버에서 데이터를 불러오는 중인지 여부를 나타냅니다 (Progress 띄우기 용도)
  final bool isLoading;

  const CounterState({this.count = 0, this.isLoading = false});

  /// [copyWith] 메서드 (매우 중요!)
  /// BLoC에서는 상태(State)를 항상 새롭게 만들어 주어야(불변성 유지)
  /// 화면(UI)에서 상태가 바뀌었음을 인지하고 리빌드를 진행합니다.
  /// 바뀌지 않는 값은 기존 값을 재사용하고 바꿀 값만 변경하여 새 객체를 만들어 넘겨줍니다.
  CounterState copyWith({int? count, bool? isLoading}) {
    return CounterState(
      count: count ?? this.count,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
