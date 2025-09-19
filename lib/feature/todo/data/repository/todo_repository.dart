import 'package:dartz/dartz.dart';
import 'package:reference1/core/error/failures.dart';
import 'package:reference1/feature/todo/domain/entity/todo_entity.dart';

abstract class TodoRepository {
  Future<Either<Failure, List<TodoEntity>>> fetchAll();

  Future<Either<Failure, TodoEntity>> add(String title);

  Future<Either<Failure, TodoEntity>> toggle({
    required String id,
    required String state,
  });

  Future<Either<Failure, void>> delete(String id);
}
