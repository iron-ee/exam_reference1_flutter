import 'package:flutter/material.dart';
// import 'package:reference1/feature/counter/presentation/screen/counter_main_screen.dart';
import 'package:reference1/feature/simple_counter/presentation/screen/simple_counter_main_screen.dart';
// import 'package:reference1/feature/shop/presentation/screen/shop_main_screen.dart';
// import 'package:reference1/feature/todo/presentation/screen/todo_main_screen.dart';
import 'package:reference1/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init(); // 의존성 주입 초기화
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Exam BLoC Irone',
      // 초보자 교육을 위해 제일 기초화면인 CounterMainScreen 부터 띄우도록 설정합니다.
      // 나중에 TodoMainScreen() 으로 변경하시면 기존 Todo 앱이 뜹니다.
      // home: const CounterMainScreen(),
      // home: const TodoMainScreen(),
      home: const SimpleCounterMainScreen(),
    );
  }
}
