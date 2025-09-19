import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reference1/core/usecase/usecase.dart';
import 'package:reference1/feature/todo/domain/usecase/container/todo_usecases.dart';
import 'package:reference1/feature/todo/domain/usecase/toggle_todo_usecase.dart';
import 'package:reference1/feature/todo/presentation/bloc/todo_event.dart';
import 'package:reference1/feature/todo/presentation/bloc/todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoUseCases useCases;

  TodoBloc({required this.useCases}) : super(const TodoState()) {
    on<TodosRequestedEvent>(_onLoad);
    on<TodoAddedEvent>(_onAdd);
    on<TodoToggledEvent>(_onToggle);
    on<TodoDeletedEvent>(_onDelete);
    on<TodoFilterChangedEvent>(
      (e, emit) => emit(state.copyWith(selectedFilters: () => e.filters)),
    );
  }

  Future<void> _onLoad(TodosRequestedEvent e, Emitter<TodoState> emit) async {
    emit(state.copyWith(loading: true, failure: () => null));
    final r = await useCases.fetchTodos(NoParams());
    r.fold(
      (err) => emit(state.copyWith(loading: false, failure: () => err)),
      (list) => emit(state.copyWith(loading: false, items: list)),
    );
  }

  Future<void> _onAdd(TodoAddedEvent e, Emitter<TodoState> emit) async {
    final r = await useCases.addTodo(e.title);
    r.fold(
      (err) => emit(
        state.copyWith(
          toast: '추가 실패: ${err.message}',
          toastTick: state.toastTick + 1,
        ),
      ),
      (item) => emit(
        state.copyWith(
          items: [...state.items, item],
          toast: '추가됨',
          toastTick: state.toastTick + 1,
        ),
      ),
    );
  }

  Future<void> _onToggle(TodoToggledEvent e, Emitter<TodoState> emit) async {
    final r = await useCases.toggleTodo(
      ToggleTodoParams(todoId: e.id, state: e.state.label.toUpperCase()),
    );
    r.fold(
      (err) => emit(
        state.copyWith(
          toast: '토글 실패: ${err.message}',
          toastTick: state.toastTick + 1,
        ),
      ),
      (updated) {
        final next = state.items
            .map((t) => t.id == updated.id ? updated : t)
            .toList();
        emit(state.copyWith(items: next));
      },
    );
  }

  Future<void> _onDelete(TodoDeletedEvent e, Emitter<TodoState> emit) async {
    final r = await useCases.deleteTodo(e.id);
    r.fold(
      (err) => emit(
        state.copyWith(
          toast: '삭제 실패: ${err.message}',
          toastTick: state.toastTick + 1,
        ),
      ),
      (_) {
        final next = [...state.items]..removeWhere((t) => t.id == e.id);
        emit(
          state.copyWith(
            items: next,
            toast: '삭제됨',
            toastTick: state.toastTick + 1,
          ),
        );
      },
    );
  }
}
