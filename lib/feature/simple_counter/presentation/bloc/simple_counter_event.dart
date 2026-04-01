// 초심자 가이드:
// 사용자가 일으키는 동작(이벤트)을 명시합니다.

abstract class SimpleCounterEvent {}

class SimpleCounterStartedEvent extends SimpleCounterEvent {}

class SimpleCounterIncrementedEvent extends SimpleCounterEvent {}

class SimpleCounterDecrementedEvent extends SimpleCounterEvent {}
