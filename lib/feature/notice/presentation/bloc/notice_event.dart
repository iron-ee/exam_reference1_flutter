import 'package:equatable/equatable.dart';
import 'package:reference1/feature/notice/domain/usecase/set_notice_read_usecase.dart';

abstract class NoticeEvent extends Equatable {
  const NoticeEvent();

  @override
  List<Object?> get props => [];
}

class FetchNoticesEvent extends NoticeEvent {}

class FetchNoticeDetailEvent extends NoticeEvent {}

class SetNoticeDetailReadEvent extends NoticeEvent {
  /// 필요한 매개변수를 이벤트에서 받아준다.
  final NoticeReadParams params;

  const SetNoticeDetailReadEvent({required this.params});

  @override
  List<Object?> get props => [params];
}
