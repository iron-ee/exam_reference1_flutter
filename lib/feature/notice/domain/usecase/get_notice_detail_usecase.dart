import 'package:dartz/dartz.dart';
import 'package:reference1/core/error/failures.dart';
import 'package:reference1/core/usecase/usecase.dart';
import 'package:reference1/feature/notice/data/repository/notice_repository.dart';
import 'package:reference1/feature/notice/domain/entity/locale_labels_entity.dart';

class GetNoticeDetailUseCase implements UseCase<LocaleLabelsEntity, NoParams> {
  final NoticeRepository repo;

  GetNoticeDetailUseCase(this.repo);

  @override
  Future<Either<Failure, LocaleLabelsEntity>> call(NoParams params) async {
    return await repo.getNoticesDetails();
  }
}
