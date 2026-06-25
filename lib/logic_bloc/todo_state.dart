// ignore_for_file: unused_import

import 'package:todo_app/models_bs_logic/todo.dart';
import 'package:todo_app/logic_bloc/todo_event.dart';

abstract class TodoState {}

class TodoInitial extends TodoState {}

class TodoLoading extends TodoState {}

class TodoLoaded extends TodoState {
  final List<Todo> todos;
  final String filter;
  TodoLoaded(this.todos, {this.filter = 'all'});
}

class TodoError extends TodoState {
  final String message;
  TodoError(this.message);
}