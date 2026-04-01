import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../injection_container.dart';
import '../bloc/counter_bloc.dart';
import '../bloc/counter_event.dart';
import '../bloc/counter_state.dart';

/// 초심자 가이드:
/// 이 화면은 '카운터 상태 관리'가 적용된 [가장 기초 예제]를 보여주는 스크린입니다.
/// Clean Architecture와 BLoC, DI(의존성 주입)이 어떻게 어우러져 작동하는지
/// 가장 쉽고 단순한 형태로 확인해볼 수 있습니다.
class CounterMainScreen extends StatelessWidget {
  const CounterMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ---------------------------------------------------------------------------------
    // 1. [BlocProvider]: BLoC 객체의 생명주기를 관리하고 위젯 트리 하위 자식에게 Provide 해줍니다.
    //    `sl<CounterBloc>()` 을 통해 GetIt(의존성 주입)에 등록한 Bloc를 꺼내 쓰게 됩니다.
    //    그리고 `..add(CounterStartedEvent())` 캐스케이드 연산자를 사용하여
    //    열자마자 바로 초기 이벤트를 시작하도록 신호를 보냅니다.
    // ---------------------------------------------------------------------------------
    return BlocProvider(
      create: (_) => sl<CounterBloc>()..add(CounterStartedEvent()),
      child: Scaffold(
        appBar: AppBar(title: const Text('기초 카운터 (BLoC + Clean Arch)')),

        // 화면 정중앙 배치
        body: Center(
          // -----------------------------------------------------------------------------
          // 2. [BlocBuilder]: BLoC 안에 있는 특정 상태(State)의 데이터를 읽어와서
          //    자신의 자식 위젯을 데이터 변경 때마다 '다시 그려주는(Rebuild)' 위젯입니다.
          //    상태(state) 객체가 여기서부터는 실시간으로 구독되기 시작합니다.
          // -----------------------------------------------------------------------------
          child: BlocBuilder<CounterBloc, CounterState>(
            builder: (context, state) {
              // state.isLoading 이 켜져 있을 때(초기 통신 중일 때)는 동그라미 로딩 스피너를 보여줍니다.
              if (state.isLoading) {
                return const CircularProgressIndicator();
              }

              // 평상시에는 이렇게 숫자 데이터를 표기해줍니다.
              return Text(
                '카운트: ${state.count}',
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
        ),

        // Builder 위젯이 필요한 이유:
        // BlocProvider 안에 있는 CounterBloc 을 [context]로 부터 찾아야 하는데 (context.read를 통해),
        // 상위에 있는 context를 그대로 쓰면 아직 제공(Provide)된 범위 밖이므로 에러(BlocProvider.of 못찾음)가 터집니다.
        // 그래서 새로운 문맥(Context)인 `ctx`를 꺼내서 해당 위치의 자식으로써 찾게끔 해주는 트릭입니다.
        floatingActionButton: Builder(
          builder: (ctx) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // -----------------------------------------------------------------------
                // [context.read]: BLoC을 딱 '한 번' 읽어와서 이벤트를 발송(Trigger)할 때 적합합니다.
                // 화면의 상태(UI 값 변경)를 구독(Subscribe)하지는 않기 때문에 버튼 클릭용으로 주로 씁니다.
                // -----------------------------------------------------------------------
                FloatingActionButton(
                  // 증가 버튼 [+] 클릭 시 해당 이벤트 BLoC에 전달
                  onPressed: () =>
                      ctx.read<CounterBloc>().add(CounterIncrementedEvent()),
                  child: const Icon(Icons.add),
                ),
                const SizedBox(height: 12),

                FloatingActionButton(
                  // 감소 버튼 [-] 클릭 시 해당 이벤트 BLoC에 전달
                  onPressed: () =>
                      ctx.read<CounterBloc>().add(CounterDecrementedEvent()),
                  child: const Icon(Icons.remove),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
