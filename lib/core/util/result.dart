import 'package:dartz/dartz.dart';
import 'package:reference1/core/error/failures.dart';

typedef Result<T> = Future<Either<Failure, T>>;

Either<Failure, T> ok<T>(T value) => Right(value);
Either<Failure, T> err<T>(Failure failure) => Left(failure);
