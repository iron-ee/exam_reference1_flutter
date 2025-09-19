import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:reference1/core/error/failures.dart';
import 'package:reference1/core/usecase/usecase.dart';
import 'package:reference1/feature/todo/data/repository/todo_repository.dart';
import 'package:reference1/feature/todo/domain/entity/todo_entity.dart';

class ToggleTodoUseCase implements UseCase<TodoEntity, ToggleTodoParams> {
  final TodoRepository repo;

  ToggleTodoUseCase(this.repo);

  @override
  Future<Either<Failure, TodoEntity>> call(ToggleTodoParams params) =>
      repo.toggle(id: params.todoId, state: params.state);
}

class ToggleTodoParams extends Equatable {
  final String todoId;
  final String state;

  const ToggleTodoParams({required this.todoId, required this.state});

  @override
  List<Object?> get props => [todoId];
}
