import 'package:dartz/dartz.dart';
import 'package:reference1/core/error/failures.dart';
import 'package:reference1/feature/todo/data/api/todo_data_source.dart';
import 'package:reference1/feature/todo/data/repository/todo_repository.dart';
import 'package:reference1/feature/todo/domain/entity/todo_entity.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoDataSource dataSource;

  TodoRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, List<TodoEntity>>> fetchAll() async {
    try {
      final list = await dataSource.fetchAll();
      return Right(list.map((e) => e.toEntity()).toList());
    } catch (e) {
      return Left(StorageFailure(message: '불러오기 실패'));
    }
  }

  @override
  Future<Either<Failure, TodoEntity>> add(String title) async {
    try {
      if (title.trim().length < 2) {
        return Left(ValidationFailure(message: '2자 이상 입력해주세요'));
      }
      final m = await dataSource.add(title.trim());
      return Right(m.toEntity());
    } catch (_) {
      return Left(StorageFailure(message: '추가 실패'));
    }
  }

  @override
  Future<Either<Failure, TodoEntity>> toggle({
    required String id,
    required String state,
  }) async {
    try {
      final m = await dataSource.toggle(id: id, state: state);
      return Right(m.toEntity());
    } catch (_) {
      return Left(StorageFailure(message: '토글 실패'));
    }
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    try {
      await dataSource.delete(id);
      return Right(null);
    } catch (_) {
      return Left(StorageFailure(message: '삭제 실패'));
    }
  }
}
