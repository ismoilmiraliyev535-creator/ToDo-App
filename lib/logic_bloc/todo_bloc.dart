// ignore_for_file: unused_import, unnecessary_null_comparison, avoid_print

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/logic_bloc/todo_event.dart';
import 'package:todo_app/logic_bloc/todo_state.dart';
import 'package:todo_app/database_sqlite/sqlite.dart';
import 'package:todo_app/models_bs_logic/todo.dart';
import 'package:todo_app/servecie/api_service.dart';
import 'package:todo_app/core/notification.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository repository;

  TodoBloc(this.repository) : super(TodoInitial()) {

    on<AddTodo>((event, emit) async {
      try {
        await repository.addTodo(event.todo);
        print('Todo added: ${event.todo.title}');
        print('Scheduling for: ${event.todo.time}');  

        final int notificationId = event.todo.id ?? event.todo.title.hashCode;

        await NotificationService().scheduleNotification(
        id: notificationId,
        title: event.todo.title,
        scheduledTime: event.todo.time.subtract(const Duration(minutes: 30)),
      ); 
        print('Notification scheduled!');  
        add(FetchTodos()); 
      } catch (e) {
        print('Error: $e');
        emit(TodoError(e.toString()));
      }
    });

    on<UpdateTodo>((event, emit) async {
      try {
        await repository.updateTodo(event.todo);
        final int notificationId = event.todo.id ?? event.todo.title.hashCode;
        if (event.todo.isCompleted) {
        await NotificationService().cancelNotification(notificationId);
         } else {
        await NotificationService().scheduleNotification(
          id: notificationId,
          title: event.todo.title,
          scheduledTime: event.todo.time.subtract(const Duration(minutes: 30)),
        );
      }
        add(FetchTodos());
      } catch (e) {
        emit(TodoError(e.toString()));
      }
    });

    on<DeleteTodo>((event, emit) async {
      try {
        await repository.deleteTodo(event.id);
        await NotificationService().cancelNotification(event.id);
        add(FetchTodos());
      } catch (e) {
        emit(TodoError(e.toString()));
      }
    });

    on<FilterTodos>((event, emit) async {
      final todos = await repository.getTodos();
      final filtered = switch (event.filter) {
        'active'    => todos.where((t) => !t.isCompleted).toList(),
        'completed' => todos.where((t) => t.isCompleted).toList(),
        _           => todos,
      };
      emit(TodoLoaded(filtered, filter: event.filter));
    });

    on<SearchTodos>((event, emit) async {
      final todos = await repository.getTodos();
      final result = todos
      .where((t) => t.title.toLowerCase().contains(event.query.toLowerCase()))
      .toList();
      emit(TodoLoaded(result));
    });

    on<ArchiveTodo>((event, emit) async {
      final state = this.state;
        if (state is TodoLoaded) {
        final todo = state.todos.firstWhere((t) => t.id == event.id);
        await repository.updateTodo(todo.copyWith(isArchived: true));
        add(FetchTodos());
      }
    });

    on<FetchTodos>((event, emit) async {
        try {
        final todos = await repository.getTodos();
        final active = todos.where((t) => !t.isArchived).toList();
        emit(TodoLoaded(active));
      } catch (e) {
        emit(TodoError(e.toString()));
      }
    });
  }
}