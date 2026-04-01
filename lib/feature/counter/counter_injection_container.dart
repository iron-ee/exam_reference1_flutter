import 'package:reference1/injection_container.dart';

import 'data/api/counter_data_source.dart';
import 'data/repository/counter_repository_impl.dart';
import 'domain/repository/counter_repository.dart';
import 'domain/usecase/counter_usecases.dart';
import 'presentation/bloc/counter_bloc.dart';

/// 초심자 가이드:
/// DI(Dependency Injection, 의존성 주입)를 설정해주는 파일입니다.
/// 클래스가 다른 클래스를 사용할 때 "직접 new(새로 만들기) 해서 쓰는 대신",
/// 이 공용 팩토리에서 미리 조립된 부품들을 가져다가 쓰는 개념입니다. (주로 GetIt 사용)
/// 이를 통해 코드 간의 결합도가 낮아져 나중에 수정하거나 테스트(Mocking)하기 쉬워집니다.
void initCounterDI() {
  // 1. 데이터 소스 (Data Source)
  // 카운트 값을 관리하는 기본 데이터 원천
  sl.registerLazySingleton<CounterDataSource>(
    () => CounterLocalDataSourceImpl(),
  );

  // 2. 레퍼지토리 (Repository)
  // 데이터 계층과 도메인 계층을 이어주는 다리 (필요한 경우 여기서 API와 LocalDB의 데이터를 병합합니다)
  sl.registerLazySingleton<CounterRepository>(
    () => CounterRepositoryImpl(
      sl(),
    ), // sl()을 적으면 자동으로 CounterDataSource 구현체를 찾아서 넣어줍니다.
  );

  // 3. 유스케이스 (Use Cases)
  // 앱에서 제공할 구체적인 서비스 행동들 (카운트 가져오기, 증가, 감소)
  sl.registerFactory(() => GetCountUseCase(sl()));
  sl.registerFactory(() => IncrementUseCase(sl()));
  sl.registerFactory(() => DecrementUseCase(sl()));

  // 여러 개의 유스케이스를 관리하기 쉽게 모아주는 묶음(컨테이너) 객체 등록
  sl.registerLazySingleton(
    () => CounterUseCases(getCount: sl(), increment: sl(), decrement: sl()),
  );

  // 4. 프리젠테이션 계층 (BLoC)
  // 화면(UI)의 상태를 관리하기 위한 BLoC. Factory로 등록하여 요청할 때마다 새 객체를 만들거나,
  // 앱 전체에서 하나(Singleton)로 쓰려면 LazySingleton으로 등록합니다.
  // 이 기본 예제에서는 페이지가 생성될 때마다 매번 BLoC가 파괴/생성되게 둡니다.
  sl.registerFactory(() => CounterBloc(useCases: sl()));
}
