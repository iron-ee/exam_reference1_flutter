import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecase/counter_usecases.dart';
import 'counter_event.dart';
import 'counter_state.dart';

/// 초심자 가이드:
/// BLoC (Business Logic Component)은 안드로이드/iOS/웹 등 다양한 환경에서 UI 부분을 제외한
/// '순수한 비즈니스 규칙과 로직'을 분리해주는 패턴이자 상태관리 라이브러리입니다.
/// 화면(View)에서 이벤트(Event)가 들어오면, 거기에 맞는 로직을 실행한 뒤에
/// 화면에 변경된 상태(State)를 'emit(방출)' 해주는 공장(Factory)과 같은 역할을 합니다.
class CounterBloc extends Bloc<CounterEvent, CounterState> {
  /// 아까 선언해둔 유스케이스들(도메인 규칙)을 묶어서 가지고 옵니다.
  /// BLoC에서는 이 유스케이스를 호출해서 실제 데이터 조작의 책임을 넘깁니다.
  final CounterUseCases useCases;

  /// 생성자:
  /// BLoC이 맨 처음 띄워질 때 어떤 `초기 상태(initialState)`로 시작할지 정해줍니다.
  /// 여기서는 `CounterState()` 객체(count: 0)로 시작합니다.
  CounterBloc({required this.useCases}) : super(const CounterState()) {
    //---------------------------------------------------------
    // on<이벤트이름>() 형식으로 각 이벤트가 들어올 때의 대응을 등록합니다.
    // 여기서 비즈니스 로직을 연결해주면 화면(View)은 아무것도 신경 쓰지 않고 이벤트만 날려주면 됩니다.
    //---------------------------------------------------------

    /// 화면을 열었을 때 호출되는 [CounterStartedEvent]
    on<CounterStartedEvent>((event, emit) async {
      // 1. "잠시 기다려주세요" 하고 로딩 표시 상태로 업데이트(새 State 객체 방출)
      emit(state.copyWith(isLoading: true));

      // 2. 유스케이스를 사용해 데이터를 가져오기
      // call() 함수로 구성해두어서 바로 `useCases.getCount()` 형태로 편하게 씁니다.
      final count = await useCases.getCount();

      // 3. 데이터를 다 가져오면 로딩을 끄고 새로운 값을 방출해 화면을 다시 그리게 함
      emit(state.copyWith(count: count, isLoading: false));
    });

    /// 더하기 버튼(+)을 눌렀을 때 호출되는 [CounterIncrementedEvent]
    on<CounterIncrementedEvent>((event, emit) async {
      // 값을 1 올리는 유스케이스 호출
      final count = await useCases.increment();
      // 그리고 화면에 1 올라간 값을 다시 반영해 줌 (방출)
      emit(state.copyWith(count: count));
    });

    /// 빼기 버튼(-)을 눌렀을 때 호출되는 [CounterDecrementedEvent]
    on<CounterDecrementedEvent>((event, emit) async {
      // 값을 1 내리는 유스케이스 호출
      final count = await useCases.decrement();
      // 화면에 반영
      emit(state.copyWith(count: count));
    });
  }
}
