import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repository/simple_counter_repository.dart';
import 'simple_counter_event.dart';
import 'simple_counter_state.dart';

// 초심자 가이드:
// BLoC은 '이벤트(Event)'를 받아서 '상태(State)'를 내보내는 공장(Factory)입니다.
// 조금 전(Counter 예제)에는 UseCase(기능 단위)를 거쳐서 Repository에 도달했지만,
// 이 예제에서는 구조를 극도로 단순화해, 즉시 (BLoC -> Repository) 단계로 넘어갑니다.

class SimpleCounterBloc extends Bloc<SimpleCounterEvent, SimpleCounterState> {
  // UseCase 묶음 대신, 아까 만든 단일 Repository 하나만 받습니다.
  final SimpleCounterRepository repository;

  // 상태가 맨 처음 뜰 때(SimpleCounterState())를 정의해줍니다.
  SimpleCounterBloc({required this.repository})
    : super(const SimpleCounterState()) {
    //---------------------------------------------------------
    // on<이벤트이름>() 패턴을 사용하여 행동(Event)과 동작/상태방출을 짝지어줍니다.
    //---------------------------------------------------------

    // 맨 처음 화면 생성 이벤트
    on<SimpleCounterStartedEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true)); // 잠시 대기 표시 켜기

      // UseCase 호출 대신, Repository를 바로 호출해 통신합니다.
      final count = await repository.getCount();

      emit(state.copyWith(count: count, isLoading: false)); // 완료 후 로딩 끄기
    });

    // [+] 증가 버튼 클릭 이벤트
    on<SimpleCounterIncrementedEvent>((event, emit) async {
      final count = await repository.increment();
      emit(state.copyWith(count: count));
    });

    // [-] 감소 버튼 클릭 이벤트
    on<SimpleCounterDecrementedEvent>((event, emit) async {
      final count = await repository.decrement();
      emit(state.copyWith(count: count));
    });
  }
}
