import 'package:equatable/equatable.dart';
import 'package:reference1/core/error/failures.dart';
import 'package:reference1/feature/todo/domain/entity/todo_entity.dart';
import 'package:reference1/feature/todo/domain/enum/todo_state_type.dart';

class TodoState extends Equatable {
  final List<TodoEntity> items;
  final Set<TodoStateType>? selectedFilters; // null = All, Set = 집합에 포함된 상태만
  final bool loading;
  final String? toast; // Listener에서 SnackBar 메시지
  final int toastTick; // SnackBar 트리거용 시퀀스
  final Failure? failure; // 에러뷰 문구

  const TodoState({
    this.items = const [],
    this.selectedFilters, // 기본 null = All
    this.loading = false,
    this.toast,
    this.toastTick = 0,
    this.failure,
  });

  TodoState copyWith({
    List<TodoEntity>? items,
    Set<TodoStateType>? Function()? selectedFilters,
    bool? loading,
    String? toast,
    int? toastTick,
    Failure? Function()? failure,
  }) => TodoState(
    items: items ?? this.items,
    selectedFilters: selectedFilters != null
        ? selectedFilters()
        : this.selectedFilters,
    loading: loading ?? this.loading,
    toast: toast,
    toastTick: toastTick ?? this.toastTick,
    failure: failure != null ? failure() : this.failure,
  );

  @override
  List<Object?> get props => [
    items,
    selectedFilters,
    loading,
    toast,
    toastTick,
    failure,
  ];

  // 필터로 사용
  List<TodoEntity> get filtered {
    final f = selectedFilters;
    if (f == null || f.isEmpty) return items;
    return items.where((e) => f.contains(e.state)).toList();
  }
}
