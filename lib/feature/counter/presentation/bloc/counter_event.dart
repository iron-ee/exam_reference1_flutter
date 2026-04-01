// 초심자 가이드:
// Event(이벤트)는 사용자가 화면에서 하는 행동(예: 버튼 클릭)이나
// 데이터를 가져오도록 BLoC에게 보내는 '신호(Trigger)'를 의미합니다.

/// 추상 클래스로 기본이 되는 틀을 잡아줍니다.
abstract class CounterEvent {}

/// 앱이나 화면을 제일 처음 시작할 때 발생하는 초기화용 이벤트입니다.
/// (예: 처음에 저장되어 있던 카운트 값을 불러와야 할 때 사용)
class CounterStartedEvent extends CounterEvent {}

/// [+] 버튼을 눌렀을 때 BLoC에게 값을 증가시켜달라고 요청하는 이벤트입니다.
class CounterIncrementedEvent extends CounterEvent {}

/// [-] 버튼을 눌렀을 때 BLoC에게 값을 감소시켜달라고 요청하는 이벤트입니다.
class CounterDecrementedEvent extends CounterEvent {}
