import 'package:equatable/equatable.dart';
import 'package:reference1/feature/todo/domain/enum/todo_state_type.dart';

abstract class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object?> get props => [];
}

class TodosRequestedEvent extends TodoEvent {}

class TodoAddedEvent extends TodoEvent {
  final String title;

  const TodoAddedEvent(this.title);

  @override
  List<Object?> get props => [title];
}

class TodoToggledEvent extends TodoEvent {
  final String id;
  final TodoStateType state;

  const TodoToggledEvent({required this.id, required this.state});

  @override
  List<Object?> get props => [id, state];
}

class TodoDeletedEvent extends TodoEvent {
  final String id;

  const TodoDeletedEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class TodoFilterChangedEvent extends TodoEvent {
  final Set<TodoStateType>? filters;

  const TodoFilterChangedEvent(this.filters);

  @override
  List<Object?> get props => [filters];
}
