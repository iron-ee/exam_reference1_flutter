import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:reference1/core/error/failures.dart';
import 'package:reference1/core/usecase/usecase.dart';
import 'package:reference1/feature/notice/data/repository/notice_repository.dart';

class SetNoticeReadUseCase implements UseCase<void, NoticeReadParams> {
  final NoticeRepository repo;

  SetNoticeReadUseCase(this.repo);

  @override
  Future<Either<Failure, void>> call(NoticeReadParams params) async {
    /// 유효한 id 값 범위인지 미리 검증해보기
    if (params.noticeId <= 0) {
      return Future.value(
        Left(const ValidationFailure(message: 'id must be positive')),
      );
    }
    return await repo.getNoticeRead(noticeId: params.noticeId);
  }
}

class NoticeReadParams extends Equatable {
  final int noticeId;

  const NoticeReadParams({required this.noticeId});

  @override
  List<Object?> get props => [noticeId];
}
