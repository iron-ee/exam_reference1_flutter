import 'package:dartz/dartz.dart';
import 'package:reference1/core/error/failures.dart';
import 'package:reference1/feature/notice/domain/entity/locale_labels_entity.dart';

abstract class NoticeRepository {
  Future<Either<Failure, LocaleLabelsEntity>> getNotices();
  Future<Either<Failure, LocaleLabelsEntity>> getNoticesDetails();
  Future<Either<Failure, void>> getNoticeRead({required int noticeId});
}
