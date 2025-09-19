import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reference1/feature/todo/domain/enum/todo_state_type.dart';
import 'package:reference1/feature/todo/presentation/bloc/todo_bloc.dart';
import 'package:reference1/feature/todo/presentation/bloc/todo_event.dart';
import 'package:reference1/feature/todo/presentation/bloc/todo_state.dart';
import 'package:reference1/feature/todo/presentation/widget/todo_empty_view.dart';
import 'package:reference1/injection_container.dart';

class TodoMainScreen extends StatefulWidget {
  const TodoMainScreen({super.key});

  @override
  State<TodoMainScreen> createState() => _TodoMainScreenState();
}

class _TodoMainScreenState extends State<TodoMainScreen> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    /// BlocProvider -> 사용할 Bloc 주입
    return BlocProvider(
      /// GetIt(DI)로 등록해놓았기 때문에 sl<TodoBloc>() 으로 TodoBloc 주입
      ///
      /// .. -> Dart 언어가 제공하는 케스케이드 표기법(Cascade notation)
      /// 여러 메서드를 체이닝하듯 호출할 수 있다.
      ///
      /// 해당 TodoMainScreen의 context에 TodoBloc를 주입하고
      /// 바로 TodosRequestedEvent 이벤트를 호출하여 초기 데이터를 가져온다.
      create: (_) => sl<TodoBloc>()..add(TodosRequestedEvent()),
      child: Builder(
        builder: (ctx) {
          return Scaffold(
            appBar: AppBar(
              /// BlocSelector -> 일부 필드만 구독하여 마이크로한 리빌드를 할 때 주로 사용한다.
              /// 여기서는 TodoState 에서 filtered 값의 길이를 구독하고 있다가 값이 바뀌면 리빌드
              title: BlocSelector<TodoBloc, TodoState, int>(
                selector: (s) => s.filtered.length,
                builder: (_, count) => Text('TODO ($count)'),
              ),
              actions: [
                PopupMenuButton<Set<TodoStateType>?>(
                  onSelected: (filters) {
                    /// context.read() -> 한 번 참조하여 이벤트를 발행할 때 사용한다.
                    /// context.read<Bloc지정>().add(이벤트 발행) -> 보통 이런식으로 사용
                    /// 여기서는 TodoBloc에 등록해놓은 TodoFilterChangedEvent를 발행시켰다.
                    /// 그럼 TodoBloc -> on<TodoFilterChangedEvent>()으로 등록되어 있는 이벤트의 비즈니스 로직이 동작하게 된다.
                    ctx.read<TodoBloc>().add(TodoFilterChangedEvent(filters));
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(value: {}, child: Text('All')),
                    ...TodoStateType.values.map(
                      (e) => PopupMenuItem(value: {e}, child: Text(e.label)),
                    ),
                  ],
                ),
              ],
            ),

            /// BlocListener -> 상태를 구독하여 사이드이펙트(팝업, 스낵바, 특정 이벤트, 네비게이션 등)을 발생시킬 때 주로 사용한다.
            /// Bloc에서 emit이 발생할 때 마다 리스너는 캐치를 할 수 있다.
            ///
            /// 여기서는 listenWhen 이라는 속성을 사용했는데 조건을 걸어주는 것이다.
            /// 조건이 충족하면 listener가 동작한다.
            body: BlocListener<TodoBloc, TodoState>(
              listenWhen: (p, c) =>
                  p.toastTick != c.toastTick && c.toast != null,
              listener: (ctx2, state) {
                ScaffoldMessenger.of(ctx2)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(SnackBar(content: Text(state.toast!)));
              },
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _ctrl,
                            decoration: const InputDecoration(labelText: '할 일'),
                            onSubmitted: (_) => _add(ctx),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () => _add(ctx),
                          child: const Text('추가'),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    /// BlocBuilder -> 일반적인 화면 그리는 Builder
                    /// Bloc에서 emit이 발생할 때 해당되는 상태(state)를 받아서 화면을 빌드한다.
                    ///
                    /// 여기서도 buildWhen 이라는 속성을 사용해서 빌드 조건을 걸어두었다.
                    /// 조건이 충족하면 builder가 화면을 빌드한다.
                    /// if else 문을 사용해서 상태(state)에 따라서 위젯을 구분해줄 수도 있다.
                    child: BlocBuilder<TodoBloc, TodoState>(
                      buildWhen: (p, c) =>
                          p.items != c.items ||
                          p.selectedFilters != c.selectedFilters ||
                          p.loading != c.loading ||
                          p.failure != c.failure,
                      builder: (listCtx, state) {
                        if (state.loading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        if (state.failure != null) {
                          return TodoEmptyView('에러: ${state.failure!.message}');
                        }
                        final list = state.filtered;
                        if (list.isEmpty) {
                          return const TodoEmptyView('작성된 할 일이 없어요');
                        }

                        return ListView.builder(
                          itemCount: list.length,
                          itemBuilder: (rowCtx, i) {
                            final t = list[i];
                            return ListTile(
                              title: Text(
                                t.title,
                                style: TextStyle(
                                  decoration: t.state == TodoStateType.done
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              leading: Checkbox(
                                value: t.state == TodoStateType.done,
                                onChanged: (v) {
                                  final state = v ?? false
                                      ? TodoStateType.done
                                      : TodoStateType.active;
                                  rowCtx.read<TodoBloc>().add(
                                    TodoToggledEvent(id: t.id, state: state),
                                  );
                                }, // read
                              ),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () => rowCtx.read<TodoBloc>().add(
                                  TodoDeletedEvent(t.id),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _add(BuildContext ctx) {
    final v = _ctrl.text;
    ctx.read<TodoBloc>().add(TodoAddedEvent(v));
    _ctrl.clear();
  }
}
