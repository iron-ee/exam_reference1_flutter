import 'package:reference1/feature/todo/data/model/todo_model.dart';

abstract class TodoDataSource {
  Future<List<TodoModel>> fetchAll();

  Future<TodoModel> add(String title);

  Future<TodoModel> toggle({required String id, required String state});

  Future<void> delete(String id);
}

class TodoLocalDataSourceImpl implements TodoDataSource {
  final List<TodoModel> _store = [
    const TodoModel(id: '1', title: 'BLoC Learning', state: 'Active'),
    const TodoModel(id: '2', title: 'BlocSelector Learning', state: 'Done'),
  ];

  @override
  Future<List<TodoModel>> fetchAll() async => List.unmodifiable(_store);

  @override
  Future<TodoModel> add(String title) async {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final m = TodoModel(id: id, title: title, state: 'Active');
    _store.add(m);
    return m;
  }

  @override
  Future<TodoModel> toggle({required String id, required String state}) async {
    final idx = _store.indexWhere((e) => e.id == id);
    if (idx == -1) throw StateError('Not found');
    final cur = _store[idx];
    final next = TodoModel(id: id, title: cur.title, state: state);
    _store[idx] = next;
    return next;
  }

  @override
  Future<void> delete(String id) async {
    _store.removeWhere((e) => e.id == id);
  }
}
