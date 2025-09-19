import 'package:dartz/dartz.dart';
import 'package:reference1/core/error/failures.dart';
import 'package:reference1/core/usecase/usecase.dart';
import 'package:reference1/feature/todo/data/repository/todo_repository.dart';
import 'package:reference1/feature/todo/domain/entity/todo_entity.dart';

class FetchTodoUseCase implements UseCase<List<TodoEntity>, NoParams> {
  final TodoRepository repo;

  FetchTodoUseCase(this.repo);

  @override
  Future<Either<Failure, List<TodoEntity>>> call(NoParams params) =>
      repo.fetchAll();
}
