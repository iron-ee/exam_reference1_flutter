import 'package:equatable/equatable.dart';
import 'package:reference1/feature/notice/domain/entity/locale_labels_entity.dart';

abstract class NoticeState extends Equatable {
  const NoticeState();

  @override
  List<Object?> get props => [];
}

/// NoticeBloc 초기 상태
class NoticeInit extends NoticeState {}

/// FetchNoticesEvent 의 로딩 상태
class FetchNoticesLoading extends NoticeState {}

/// FetchNoticesEvent 의 완료 상태
class FetchNoticesLoaded extends NoticeState {
  /// 상태 데이터
  final LocaleLabelsEntity entity;

  const FetchNoticesLoaded(this.entity);

  @override
  List<Object?> get props => [entity];
}

/// FetchNoticesEvent 의 에러 상태
class FetchNoticesError extends NoticeState {
  /// 에러 데이터
  final String message;

  const FetchNoticesError({required this.message});

  @override
  List<Object?> get props => [message];
}

/// FetchNoticeDetailEvent 의 로딩 상태
class FetchNoticeDetailLoading extends NoticeState {}

/// FetchNoticeDetailEvent 의 완료 상태
class FetchNoticeDetailLoaded extends NoticeState {
  /// 상태 데이터
  final LocaleLabelsEntity entity;

  const FetchNoticeDetailLoaded(this.entity);

  @override
  List<Object?> get props => [entity];
}

/// FetchNoticeDetailEvent 의 에러 상태
class FetchNoticeDetailError extends NoticeState {
  /// 에러 데이터
  final String message;

  const FetchNoticeDetailError({required this.message});

  @override
  List<Object?> get props => [message];
}

/// SetNoticeReadEvent 의 로딩 상태
class NoticeDetailReadLoading extends NoticeState {}

/// SetNoticeReadEvent 의 완료 상태
class NoticeDetailReadLoaded extends NoticeState {}

/// SetNoticeReadEvent 의 에러 상태
class NoticeDetailReadError extends NoticeState {
  /// 에러 데이터
  final String message;

  const NoticeDetailReadError({required this.message});

  @override
  List<Object?> get props => [message];
}
