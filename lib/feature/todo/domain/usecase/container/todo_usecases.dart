import 'package:reference1/feature/todo/domain/usecase/add_todo_usecase.dart';
import 'package:reference1/feature/todo/domain/usecase/delete_todo_usecase.dart';
import 'package:reference1/feature/todo/domain/usecase/fetch_todo_usecase.dart';
import 'package:reference1/feature/todo/domain/usecase/toggle_todo_usecase.dart';

class TodoUseCases {
  final FetchTodoUseCase fetchTodos;
  final AddTodoUseCase addTodo;
  final ToggleTodoUseCase toggleTodo;
  final DeleteTodoUseCase deleteTodo;

  TodoUseCases({
    required this.fetchTodos,
    required this.addTodo,
    required this.toggleTodo,
    required this.deleteTodo,
  });
}
