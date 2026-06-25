import 'package:todo_app/models_bs_logic/todo.dart';
import 'package:todo_app/database_sqlite/sqlite.dart';

abstract class TodoRepository {
  Future<List<Todo>> getTodos();
  Future<void> addTodo(Todo todo);
  Future<void> updateTodo(Todo todo);
  Future<void> deleteTodo(int id);
}

class TodoRepositoryImpl implements TodoRepository {
  final LocalDatasource localDatasource;

  TodoRepositoryImpl(this.localDatasource);

  @override
  Future<List<Todo>> getTodos() async {
    return await localDatasource.getTodos();
  }

  @override
  Future<void> addTodo(Todo todo) async {
    await localDatasource.addTodo(todo);
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    await localDatasource.updateTodo(todo);
  }

  @override
  Future<void> deleteTodo(int id) async {
    await localDatasource.deleteTodo(id);
  }
}