import 'package:reference1/feature/todo/domain/enum/todo_state_type.dart';

class TodoEntity {
  final String id;
  final String title;
  final TodoStateType state;

  const TodoEntity({
    required this.id,
    required this.title,
    required this.state,
  });

  TodoEntity copyWith({String? id, String? title, TodoStateType? state}) =>
      TodoEntity(
        id: id ?? this.id,
        title: title ?? this.title,
        state: state ?? this.state,
      );
}
