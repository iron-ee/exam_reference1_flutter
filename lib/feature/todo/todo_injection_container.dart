import 'package:reference1/feature/todo/data/api/todo_data_source.dart';
import 'package:reference1/feature/todo/data/repository/todo_repository.dart';
import 'package:reference1/feature/todo/data/repository/todo_repository_impl.dart';
import 'package:reference1/feature/todo/domain/usecase/add_todo_usecase.dart';
import 'package:reference1/feature/todo/domain/usecase/container/todo_usecases.dart';
import 'package:reference1/feature/todo/domain/usecase/delete_todo_usecase.dart';
import 'package:reference1/feature/todo/domain/usecase/fetch_todo_usecase.dart';
import 'package:reference1/feature/todo/domain/usecase/toggle_todo_usecase.dart';
import 'package:reference1/feature/todo/presentation/bloc/todo_bloc.dart';
import 'package:reference1/injection_container.dart';

void initTodoDI() {
  /// Data - API Service
  sl.registerLazySingleton<TodoDataSource>(() => TodoLocalDataSourceImpl());

  /// Data - Repository
  sl.registerLazySingleton<TodoRepository>(() => TodoRepositoryImpl(sl()));

  /// Domain - UseCase
  sl.registerFactory(() => FetchTodoUseCase(sl()));
  sl.registerFactory(() => AddTodoUseCase(sl()));
  sl.registerFactory(() => ToggleTodoUseCase(sl()));
  sl.registerFactory(() => DeleteTodoUseCase(sl()));
  sl.registerLazySingleton(
    () => TodoUseCases(
      fetchTodos: sl(),
      addTodo: sl(),
      toggleTodo: sl(),
      deleteTodo: sl(),
    ),
  );

  /// Presentation - BLoC
  sl.registerFactory(() => TodoBloc(useCases: sl()));
}
