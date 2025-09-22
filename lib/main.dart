import 'package:flutter/material.dart';
import 'package:reference1/feature/todo/presentation/screen/todo_main_screen.dart';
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
      home: const TodoMainScreen(),
      // home: const ShopMainScreen(),
    );
  }
}
