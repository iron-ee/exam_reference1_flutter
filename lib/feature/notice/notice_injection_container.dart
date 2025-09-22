import 'package:reference1/feature/notice/data/api/notice_data_source.dart';
import 'package:reference1/feature/notice/data/repository/notice_repository.dart';
import 'package:reference1/feature/notice/data/repository/notice_repository_impl.dart';
import 'package:reference1/feature/notice/domain/usecase/get_notice_detail_usecase.dart';
import 'package:reference1/feature/notice/domain/usecase/get_notices_usecase.dart';
import 'package:reference1/feature/notice/domain/usecase/notice_usecases.dart';
import 'package:reference1/feature/notice/domain/usecase/set_notice_read_usecase.dart';
import 'package:reference1/feature/notice/presentation/bloc/notice_bloc.dart';
import 'package:reference1/injection_container.dart';

void initNoticeDI() {
  /// 가장 많이 사용되는 DI 생성 방식
  /// registerLazySingleton (싱글톤) -> 전역으로 인스턴스 하나만 유지
  /// registerFactory (팩토리) -> 선언할 때 마다 인스턴스 생성

  /// Data - API Service
  /// sl.registerLazySingleton<NoticeDataSource>(() => NoticeDataSource());
  /// 위의 코드랑 아래 코드의 동작은 똑같음 아래처럼 타입 추론해서 사용할 수 있음
  sl.registerLazySingleton(() => NoticeDataSource());

  /// Data <-> Domain - Repository
  /// sl.registerLazySingleton<NoticeRepository>(() => NoticeRepositoryImpl(sl<NoticeDataSource>()));
  /// 위의 코드랑 아래랑 동작은 동일
  sl.registerLazySingleton<NoticeRepository>(() => NoticeRepositoryImpl(sl()));

  /// Domain - UseCase
  sl.registerFactory(() => GetNoticesUseCase(sl()));
  sl.registerFactory(() => GetNoticeDetailUseCase(sl()));
  sl.registerFactory(() => SetNoticeReadUseCase(sl()));

  /// Domain - UseCases
  /// sl.registerLazySingleton<NoticeUseCases>(
  ///   () => NoticeUseCases(
  ///     getNotices: sl<GetNoticesUseCase>(),
  ///     getNoticeDetail: sl<GetNoticeDetailUseCase>(),
  ///     setNoticeRead: sl<SetNoticeReadUseCase>(),
  ///   ),
  /// );
  /// 위의 코드랑 아래랑 동작 동일
  sl.registerLazySingleton(
    () => NoticeUseCases(
      getNotices: sl(),
      getNoticeDetail: sl(),
      setNoticeRead: sl(),
    ),
  );

  /// Presentation - BLoC
  /// sl.registerFactory<NoticeBloc>(
  ///   () => NoticeBloc(useCases: sl<NoticeUseCases>()),
  /// );
  /// 위아래 동일
  sl.registerFactory(() => NoticeBloc(useCases: sl()));
}
