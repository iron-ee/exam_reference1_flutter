import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reference1/core/error/failure_to_message_mapper.dart';
import 'package:reference1/core/usecase/usecase.dart';
import 'package:reference1/feature/notice/domain/usecase/notice_usecases.dart';
import 'package:reference1/feature/notice/presentation/bloc/notice_event.dart';
import 'package:reference1/feature/notice/presentation/bloc/notice_state.dart';

class NoticeBloc extends Bloc<NoticeEvent, NoticeState> {
  final NoticeUseCases useCases;

  NoticeBloc({required this.useCases}) : super(NoticeInit()) {
    /// 해당 이벤트 감지 및 메서드 호출
    on<FetchNoticesEvent>(_onFetchNotices);
    on<FetchNoticeDetailEvent>(_onFetchNoticeDetail);
    on<SetNoticeDetailReadEvent>(_onSetNoticeRead);
  }

  /// FetchNoticesEvent 비즈니스 로직
  Future<void> _onFetchNotices(
    FetchNoticesEvent event,
    Emitter<NoticeState> emit,
  ) async {
    /// emit -> 상태 없데이트
    emit(FetchNoticesLoading());

    final result = await useCases.getNotices.call(NoParams());

    /// Either의 fold 메소드를 사용해 성공/실패 로직을 분기
    result.fold(
      (failure) {
        /// 실패 시 Error 상태 메시지 발행
        emit(
          FetchNoticesError(
            message: FailureToMessageMapper.mapFailureToMessage(failure),
          ),
        );
      },
      (result) {
        /// 성공 시 Loaded 상태 발행
        emit(FetchNoticesLoaded(result));
      },
    );
  }

  /// FetchNoticeDetailEvent 비즈니스 로직
  Future<void> _onFetchNoticeDetail(
    FetchNoticeDetailEvent event,
    Emitter<NoticeState> emit,
  ) async {
    /// emit -> 상태 없데이트
    emit(FetchNoticeDetailLoading());

    final result = await useCases.getNoticeDetail.call(NoParams());

    /// Either의 fold 메소드를 사용해 성공/실패 로직을 분기
    result.fold(
      (failure) {
        /// 실패 시 Error 상태 메시지 발행
        emit(
          FetchNoticeDetailError(
            message: FailureToMessageMapper.mapFailureToMessage(failure),
          ),
        );
      },
      (result) {
        /// 성공 시 Loaded 상태 발행
        emit(FetchNoticeDetailLoaded(result));
      },
    );
  }

  /// SetNoticeDetailReadEvent 비즈니스 로직
  Future<void> _onSetNoticeRead(
    SetNoticeDetailReadEvent event,
    Emitter<NoticeState> emit,
  ) async {
    /// emit -> 상태 없데이트
    emit(NoticeDetailReadLoading());

    /// 필요한 params 값들은 event 에서 받아와서 주입
    final result = await useCases.setNoticeRead.call(event.params);

    /// Either의 fold 메소드를 사용해 성공/실패 로직을 분기
    result.fold(
          (failure) {
        /// 실패 시 Error 상태 메시지 발행
        emit(
          NoticeDetailReadError(
            message: FailureToMessageMapper.mapFailureToMessage(failure),
          ),
        );
      },
          (result) {
        /// 성공 시 Loaded 상태 발행
        emit(NoticeDetailReadLoaded());
      },
    );
  }
}
