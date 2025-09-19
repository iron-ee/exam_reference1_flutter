import 'package:dartz/dartz.dart';
import 'package:reference1/core/error/failures.dart';
import 'package:reference1/core/usecase/usecase.dart';
import 'package:reference1/feature/todo/data/repository/todo_repository.dart';
import 'package:reference1/feature/todo/domain/entity/todo_entity.dart';

class AddTodoUseCase implements UseCase<TodoEntity, String> {
  final TodoRepository repo;

  AddTodoUseCase(this.repo);

  @override
  Future<Either<Failure, TodoEntity>> call(String title) => repo.add(title);
}
