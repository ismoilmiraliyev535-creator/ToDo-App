// ignore_for_file: unused_import

import 'dart:convert';

class Todo {
  Todo({
    this.id, 
    required this.title, 
    this.description, 
    required this.isCompleted, 
    required this.time, 
    required this.priority,
    this.category = 'general',
    this.isArchived = false
  });
  
  final int? id;
  final String title;
  final String? description;
  final bool isCompleted;
  final DateTime time;
  final String priority;
  final String category;
  final bool isArchived;

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'description': description,
    'isCompleted': isCompleted ? 1 : 0,
    'time': time.toIso8601String(),
    'priority': priority,
    'category': category,
    'isArchived': isArchived ? 1 : 0 
  };

  factory Todo.fromMap(Map<String, dynamic> map) => Todo(
    id: map['id'],
    title: map['title'],
    description: map['description'], 
    isCompleted: map['isCompleted'] == 1, 
    time: DateTime.parse(map['time']),  
    priority: map['priority'],
    category: map['category'] ?? 'general',
    isArchived: map['isArchived'] == 1
  );

  Todo copyWith({
    int? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? time,
    String? priority,
    String? category,
    bool? isArchived
  }) => Todo(
    id: id ?? this.id,
    title: title ?? this.title, 
    description: description ?? this.description,
    isCompleted: isCompleted ?? this.isCompleted, 
    time: time ?? this.time, 
    priority: priority ?? this.priority,
    category: category ?? this.category,
    isArchived: isArchived ?? this.isArchived
  );
}