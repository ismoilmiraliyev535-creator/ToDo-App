import 'package:todo_app/models_bs_logic/todo.dart';

abstract class TodoEvent {}

class FetchTodos extends TodoEvent {}

class AddTodo extends TodoEvent {
  final Todo todo;
  AddTodo(this.todo);
}

class UpdateTodo extends TodoEvent {
  final Todo todo;
  UpdateTodo(this.todo);
}

class DeleteTodo extends TodoEvent {
  final int id;
  DeleteTodo(this.id);
}

class FilterTodos extends TodoEvent {
  final String filter;
  FilterTodos(this.filter);
}

class SearchTodos extends TodoEvent {
  final String query;
  SearchTodos(this.query);
}

class ArchiveTodo extends TodoEvent {
  final int id;
  ArchiveTodo(this.id);
}
