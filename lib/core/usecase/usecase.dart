import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:reference1/core/error/failures.dart';

/// 공통 유스케이스 추상 클래스
/// 성공했을 때 반환하는 결과값 T
/// 필요한 매개변수 P
abstract class UseCase<T, P> {
  Future<Either<Failure, T>> call(P params);
}

/// 매개변수가 필요 없을 때 사용하는 클래스
class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}