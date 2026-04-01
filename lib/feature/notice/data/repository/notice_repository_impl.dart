import 'package:dartz/dartz.dart';
import 'package:reference1/core/error/failures.dart';
import 'package:reference1/feature/notice/data/api/notice_data_source.dart';
import 'package:reference1/feature/notice/data/repository/notice_repository.dart';
import 'package:reference1/feature/notice/domain/entity/locale_labels_entity.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  final NoticeDataSource dataSource;

  NoticeRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, LocaleLabelsEntity>> getNotices() async {
    try {
      /// 데이터 가져오기
      final response = await dataSource.getNotices();

      /// 가져온 데이터 검증하기
      final result = response.ko;
      if (result != null) {
        /// 데이터가 정상이면 Either 의 Right 로 데이터 반환
        return Right(response.toEntity());
      } else {
        /// 데이터가 비정상이면 Left 로 에러 반환
        return const Left(UnknownFailure(message: 'Error'));
      }
    } on Failure catch (e) {
      /// Error 반환하면 되는데 지금은 API(DataSource) 에서 Failure 처리가 안되어 있는 코드라
      /// 만약에 API 서비스단 try catch 에서 Failure 처리를 했다면 여기서 catch 한 후 반환해주게 된다.
      return Left(e);
    } catch (e) {
      /// 예상치 못한 오류 발생 시 Error 처리
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, LocaleLabelsEntity>> getNoticesDetails() async {
    try {
      final response = await dataSource.getNoticesDetails();

      final result = response.en;
      if (result != null) {
        return Right(response.toEntity());
      } else {
        return const Left(UnknownFailure(message: 'Error'));
      }
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> getNoticeRead({required int noticeId}) async {
    try {
      /// 딱히 반환 데이터가 없을 때 예시
      /// 반환 데이터가 없어도 API 서비스에서 bool 값으로 반환해주는게 좀 더 안전성이 있긴 할듯
      final result = await dataSource.getNoticeRead(noticeId: noticeId);
      return Right(result);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }
}
