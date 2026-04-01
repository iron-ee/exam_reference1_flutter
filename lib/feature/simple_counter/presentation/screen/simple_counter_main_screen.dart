import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/api/simple_counter_data_source.dart';
import '../../data/repository/simple_counter_repository.dart';
import '../bloc/simple_counter_bloc.dart';
import '../bloc/simple_counter_event.dart';
import '../bloc/simple_counter_state.dart';

// 초심자 가이드:
// 의존성 주입 도구(GetIt)를 전혀 사용하지 않는(No-DI) UI 형태입니다.
// 이 화면이 생성될 때 Bloc, Repository, DataSource를 직접 조립해서 주입합니다.
// DI를 안 쓰면 구조가 눈에 직관적으로 보이지만, 앱 규모가 커질수록 결합도가 심해질 수 있다는 단점이 있습니다.
// 이 방법과 기존 Todo, Counter 방식을 비교해보며 장단점을 느껴보세요!

class SimpleCounterMainScreen extends StatelessWidget {
  const SimpleCounterMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 의존성(객체)들을 수동으로 조립합니다.
    // 과정: DataSource 생성 -> Repository에 넣음 -> 그걸 Bloc에 넣음
    final dataSource = SimpleCounterDataSource();
    final repository = SimpleCounterRepository(dataSource);
    final bloc = SimpleCounterBloc(repository: repository);

    return BlocProvider(
      // 수동으로 조립된 bloc을 바로 제공하고, 초기화 이벤트 진행
      create: (_) => bloc..add(SimpleCounterStartedEvent()),
      child: Scaffold(
        appBar: AppBar(title: const Text('직관적 심플 카운터 (No DI/UseCase)')),

        body: Center(
          child: BlocBuilder<SimpleCounterBloc, SimpleCounterState>(
            builder: (context, state) {
              if (state.isLoading) {
                // 맨 처음 로딩 상태
                return const CircularProgressIndicator();
              }

              // 불러오기가 완료된 후의 텍스트 표기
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

        // context를 재정의해서 아래쪽 FAB 버튼들이 같은 BlocProvider 안의 객체를 인지하게 합니다.
        floatingActionButton: Builder(
          builder: (ctx) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // 이벤트를 BLoC으로 날려줍니다 (전달/통보)
                FloatingActionButton(
                  onPressed: () => ctx.read<SimpleCounterBloc>().add(
                    SimpleCounterIncrementedEvent(),
                  ),
                  child: const Icon(Icons.add),
                ),
                const SizedBox(height: 12),

                FloatingActionButton(
                  onPressed: () => ctx.read<SimpleCounterBloc>().add(
                    SimpleCounterDecrementedEvent(),
                  ),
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
