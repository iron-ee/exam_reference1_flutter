import 'package:reference1/feature/notice/domain/usecase/get_notice_detail_usecase.dart';
import 'package:reference1/feature/notice/domain/usecase/set_notice_read_usecase.dart';
import 'package:reference1/feature/notice/domain/usecase/get_notices_usecase.dart';

/// 의존성 주입하기 편하게 하나로 묶어봤음
class NoticeUseCases {
  final GetNoticesUseCase getNotices;
  final GetNoticeDetailUseCase getNoticeDetail;
  final SetNoticeReadUseCase setNoticeRead;

  NoticeUseCases({
    required this.getNotices,
    required this.getNoticeDetail,
    required this.setNoticeRead,
  });
}

// class NoticeUseCases {
//   final NoticeRepositoryEither repo;
//
//   NoticeUseCases(this.repo);
//
//   Future<Either<Failure, LocaleLabelsEntity>> getNotices() =>
//       GetNoticesUseCase(repo).call(NoParams());
//
//   Future<Either<Failure, LocaleLabelsEntity>> getNoticeDetail() =>
//       GetNoticeDetailUseCase(repo).call(NoParams());
//
//   Future<Either<Failure, void>> getNoticeRead({
//     required NoticeReadParams params,
//   }) => GetNoticeReadUseCase(repo).call(params);
// }
