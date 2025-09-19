import 'package:dartz/dartz.dart';
import 'package:reference1/core/error/failures.dart';
import 'package:reference1/core/usecase/usecase.dart';
import 'package:reference1/feature/todo/data/repository/todo_repository.dart';

class DeleteTodoUseCase implements UseCase<void, String> {
  final TodoRepository repo;

  DeleteTodoUseCase(this.repo);

  @override
  Future<Either<Failure, void>> call(String id) => repo.delete(id);
}
