import 'package:reference1/feature/todo/domain/entity/todo_entity.dart';
import 'package:reference1/feature/todo/domain/enum/todo_state_type.dart';

class TodoModel {
  final String id;
  final String title;
  final String state;

  const TodoModel({required this.id, required this.title, required this.state});

  TodoEntity toEntity() =>
      TodoEntity(id: id, title: title, state: TodoStateType.fromString(state));
}
