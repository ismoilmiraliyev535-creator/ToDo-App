// ignore_for_file: unused_import, deprecated_member_use, unused_local_variable, avoid_print, unused_field, sized_box_for_whitespace, unnecessary_brace_in_string_interps, use_build_context_synchronously, prefer_final_fields, body_might_complete_normally_nullable, use_full_hex_values_for_flutter_colors

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:lottie/lottie.dart';
import 'package:todo_app/database_sqlite/sqlite.dart';
import 'package:todo_app/logic_bloc/todo_bloc.dart';
import 'package:todo_app/logic_bloc/todo_event.dart';
import 'package:todo_app/logic_bloc/todo_state.dart';
import 'package:todo_app/models_bs_logic/todo.dart';
import 'package:todo_app/screen_ui/add_task_screen.dart';
import 'package:todo_app/screen_ui/notification_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.drawerController});

  final ZoomDrawerController drawerController;

  @override
  State<HomeScreen> createState() => _HomeScreen(); 

}

class _HomeScreen extends State<HomeScreen> {

  final TextEditingController _controller = TextEditingController();
  final List<String> _categories = ['Personal', 'Work', 'Study', 'Health', 'Shopping'];
  bool _isSearching = false;
  bool _showAnimation = true;
  String? _selectedCategory; 

  final List<Color> _categoryColors = [
  Color(0xFFFF00CC),
  Color(0xFF9500FF),
  Color(0xFF0000FF),
  Color(0xFF00DB5B), 
  Color(0xFF00E6FF),
  ];

  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 100), () {
      if (mounted) setState(() => _showAnimation = false);
    });
  }

  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;
    final scale = screenWidth / 375;

    return GestureDetector(onTap: () {
      FocusScope.of(context).unfocus();},  
        child: Scaffold(
          backgroundColor: Color(0xFFFAF7FF), 
            floatingActionButton: FloatingActionButton(
              onPressed: () {Navigator.push(
                context, MaterialPageRoute(
                  builder: (context) => BlocProvider.value(value: context.read<TodoBloc>(), 
                child: AddTaskScreen(),
              )
            )
          ).then((_) {
        context.read<TodoBloc>().add(FetchTodos());
      }); 
    }, 
  elevation: 0,
    shape: CircleBorder(),
      child: Container(
        height: 68 * scale, 
        width: 68 * scale, 
          decoration: BoxDecoration(
            shape: BoxShape.circle, 
              color: Color(0xFF4D56FF), 
                boxShadow: [
              BoxShadow(
                color: Color(0xFF4D56FF).withOpacity(0.5),
                spreadRadius: 0,
                blurRadius: 30,
                offset: Offset(0, 4)
              )]
            ), 
          child: Center(
            child: SvgPicture.asset('assets/icons/plus.svg', 
              width: 22 * scale, height: 22 * scale,
                colorFilter: ColorFilter.mode(Color(0xFFFFFFFF), BlendMode.srcIn)
              )
            )
          )
        ),
      appBar: AppBar(
        scrolledUnderElevation: 0,
          backgroundColor: Colors.transparent,
            elevation: 0,
              automaticallyImplyLeading: false, 
                title: _isSearching
                  ? TextField(onChanged: (value) {
                    if (value.isEmpty) {
                      context.read<TodoBloc>().add(FetchTodos());
                    } else {
                      context.read<TodoBloc>().add(SearchTodos(value));
                    }
                  },
                  controller: _controller, 
                    cursorColor: Color(0xFF353C54),
                      autofocus: true,
                        onSubmitted: (value) {
                          context.read<TodoBloc>().add(SearchTodos(value));
                        }, 
                        style: TextStyle(
                        fontFamily: 'InterMedium', 
                        fontSize: 16 * scale, 
                        color: Color(0xFF353C54)
                      ),
                        decoration: InputDecoration(
                          hintText: 'Search...', 
                            hintStyle: TextStyle(fontFamily: 'InterMedium', fontSize: 16 * scale, color: Color(0xFF626E97)),
                              border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(vertical: 13 * scale), 
                                  prefixIcon: GestureDetector(
                                    onTap: () { setState(() {
                                      _isSearching = false;
                                      _controller.clear();
                                    });
                                    context.read<TodoBloc>().add(FetchTodos());
                                    
                                    },
                                  child: Icon(Icons.close, 
                                size: 28 * scale, 
                              color: Color(0xFF626E97)),
                            )
                          )
                        ) : Row(children: [
                          GestureDetector(
                            onTap: () => ZoomDrawer.of(context)?.toggle(),
                              child: SvgPicture.asset('assets/icons/menu.svg',
                                width: 28 * scale, height: 28 * scale,
                                  colorFilter: ColorFilter.mode(Color(0xFF626E97), BlendMode.srcIn),
                                )
                              ),
                            Spacer(),
                              GestureDetector(onTap: () => setState(() => _isSearching = true),
                                child: SvgPicture.asset('assets/icons/search.svg',
                                  width: 28 * scale, height: 28 * scale,
                                    colorFilter: ColorFilter.mode(Color(0xFF626E97), BlendMode.srcIn),
                                  )
                                ),
                              SizedBox(width: 38 * scale),
                            GestureDetector(onTap: () {
                              Navigator.push(
                                context,MaterialPageRoute(
                                  builder: (context) => NotificationScreen()
                                ));
                              }, 
                            child: BlocBuilder<TodoBloc, TodoState>(
                              builder: (context, state) {
                                int notDoneCount = 0;

                            if (state is TodoLoaded) {
                              final hozir = DateTime.now();
                              notDoneCount = state.todos.where((t) {
                                
                            return 
                              t.time.year == hozir.year &&
                              t.time.month == hozir.month &&
                              t.time.day == hozir.day &&
                              !t.isCompleted; 
                            }).length;
                          }
                        return Badge(
                          label: Text('$notDoneCount'),
                            backgroundColor: Color(0xFFFF2B2F), 
                              textColor: Colors.white,
                                textStyle: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                                  isLabelVisible: notDoneCount > 0, 
                                    child: SvgPicture.asset('assets/icons/notification.svg',
                                      width: 28 * scale, height: 28 * scale,
                                        colorFilter: ColorFilter.mode(Color(0xFF626E97), BlendMode.srcIn),
                                      )
                                    );
                                  }
                                )
                              )
                            ])
                          ),
                        body: SafeArea(
                      child: ShaderMask(
                    shaderCallback: (Rect bounds) {
                        
                    return LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black],
                      stops: [0.0, 0.06], 
                    ).createShader(bounds);
                  },
                blendMode: BlendMode.dstIn,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: 10 * scale
                      ), 
                    child: Column(
                      crossAxisAlignment: .start,
                        children: [Row(
                          children: [Padding(
                            padding: EdgeInsets.only(
                              top: 16 * scale, 
                              left: 22 * scale, 
                              right: 22 * scale
                            ),
                          child: Text('What’s App!', 
                            style: TextStyle(
                              fontFamily: 'InterSemiBold', 
                                fontSize: 36 * scale, 
                                  color: Color(0xFF353C54)
                                )
                              )
                            ),
                          AnimatedOpacity(
                            opacity: _showAnimation ? 1.0 : 0.0, 
                              duration: Duration(milliseconds: 500), 
                                child: Lottie.asset('assets/animations/hello_animation.json', 
                                  width: 110 * scale, height: 110 * scale)
                                )
                              ]),
                            SizedBox(height: 30 * scale), 
                              Padding(padding: EdgeInsets.only(
                                left: 22 * scale, 
                                right: 22 * scale
                              ),
                            child: Row(crossAxisAlignment: .start,
                              children: [
                                Text('CATEGORIES', 
                                  style: TextStyle(
                                    fontFamily: 'InterSemiBold', 
                                      fontSize: 16 * scale, letterSpacing: 1 * scale, 
                                        color: Color(0xFF8993B3)
                                      )
                                    )
                                  ])
                                ),
                              SizedBox(height: 20 * scale),
                            BlocBuilder<TodoBloc, TodoState>(
                              builder: (context, state) {
                                int completed = 0;
                                int total = 0;
                              if (state is TodoLoading) {
                                return SizedBox();
                            }
                              if (state is TodoLoaded) {
                                final today = DateTime.now(); 
                                final todayTodos = state.todos.where((t) =>
                                t.time.year == today.year &&
                                t.time.month == today.month &&
                                t.time.day == today.day &&
                                (_selectedCategory == null || t.category == _selectedCategory)
                              ).toList();
                          
                          return Padding(
                            padding: EdgeInsets.only(
                              left: 22 * scale
                            ),
                          child: SizedBox(
                            height: 110 * scale,
                              child: ListView.builder(
                                clipBehavior: Clip.none,
                                scrollDirection: Axis.horizontal,
                                itemCount: _categories.length,
                                itemBuilder: (context, index) {
                              
                                final category = _categories[index];
                                final categoryTodos = state.todos.where((t) =>
                                t.category == category &&
                                t.time.year == today.year &&
                                t.time.month == today.month &&
                                t.time.day == today.day
                                ).toList();
                                final completed = categoryTodos.where((t) => t.isCompleted).length;
                                final total = categoryTodos.length;
                                final progress = total == 0 ? 0.0 : completed / total;
                                final color = _categoryColors[index];
                                final count = categoryTodos.length; 
                          
                          return GestureDetector(onTap: () {
                            setState(() {
                              _selectedCategory = _selectedCategory == category ? null : category;
                            });
                          },
                        child: Container(
                          width: 186 * scale,
                          height: 110 * scale,
                            margin: EdgeInsets.only(right: 26 * scale),
                              decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              color: Color(0xFFFFFFFF),
                                boxShadow: [
                              BoxShadow(
                                color: Color(0xFF000000).withOpacity(0.1),
                                blurRadius: 30,
                                offset: Offset(0, 4),
                              )
                            ]),
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: 13 * scale, 
                              right: 13 * scale
                            ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                              children: [Text('$count Tasks',
                                style: TextStyle(
                                  fontFamily: 'InterMedium',
                                    fontSize: 15 * scale,
                                      color: Color(0xFF8993B3),
                                    )
                                  ),
                                Text(category,
                                  style: TextStyle(
                                    fontFamily: 'InterSemiBold',
                                      fontSize: 18 * scale,
                                        color: Color(0xFF353C54),
                                      )
                                    ),
                                  SizedBox(height: 18 * scale),
                                    TweenAnimationBuilder<double>(
                                      tween: Tween(begin: 0, end: progress),
                                      duration: Duration(milliseconds: 600),
                                      curve: Curves.easeInOut,
                                      builder: (context, value, child) {
                                        return LinearProgressIndicator(
                                          borderRadius: BorderRadius.circular(12),
                                          value: value,
                                          backgroundColor: Color(0xFFECF0FF),
                                          valueColor: AlwaysStoppedAnimation<Color>(color),
                                        );
                                      },
                                    )
                                  ])
                                )
                              )
                            );
                          }),
                        )
                      );
                    }
                  return SizedBox();
                }),
              SizedBox(height: 26 * scale),
                Padding(padding: EdgeInsets.only(
                  left: 22 * scale, 
                  right: 22 * scale
                ),
              child: Text('TODAY’S TASKS', 
                style: TextStyle(
                  fontFamily: 'InterSemiBold', 
                    fontSize: 16 * scale, 
                      letterSpacing: 1, 
                        color: Color(0xFF8993B3)
                      )
                    )
                  ),
                SizedBox(height: 20 * scale),
                  BlocBuilder<TodoBloc, TodoState>(
                    builder: (context, state) {
                      if (state is TodoLoading) { 
                        return SizedBox();
                    }
                      if (state is TodoLoaded) {
                      final today = DateTime.now();
                      final todayTodos = state.todos.where((t) =>
                      t.time.year == today.year &&
                      t.time.month == today.month &&
                      t.time.day == today.day &&
                      (_selectedCategory == null || t.category == _selectedCategory)
                      ).toList();

                    return Padding(
                      padding: EdgeInsets.only(
                        left: 22 * scale, 
                        right: 22 * scale
                      ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),

                        itemCount: todayTodos.length,
                        itemBuilder: (context, index) {
                        final todo = todayTodos[index];
                        final categoryIndex = _categories.indexOf(todo.category);
                        final color = categoryIndex != -1 ? _categoryColors[categoryIndex] : Color(0xFF4D56FF);
              
                    return Container(
                      width: 376 * scale, 
                      height: 76 * scale, 
                        margin: EdgeInsets.symmetric(vertical: 5 * scale),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22), 
                              color: Color(0xFFFFFFFF), 
                                boxShadow: [
                              BoxShadow(
                                color: Color(0xFF000000).withOpacity(0.1),
                                spreadRadius: 0,
                                blurRadius: 30,
                                offset: Offset(0, 4))
                              ]), 
                            child: Padding(
                              padding: EdgeInsets.only(
                                left: 15 * scale, 
                                right: 15 * scale
                              ), 
                            child: Row(
                              children: [GestureDetector(
                                onTap: () {context.read<TodoBloc>().add(
                                  UpdateTodo(todo.copyWith(isCompleted: !todo.isCompleted)),
                                );
                              },
                            child: AnimatedContainer(
                              duration: Duration(milliseconds: 300),
                              width: 28 * scale,
                              height: 28 * scale,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: todo.isCompleted ? color.withOpacity(0.3) : Colors.transparent,
                                border: Border.all(
                                  color: todo.isCompleted ? color.withOpacity(0.0) : color,
                                  width: 2,
                                ),
                              ),
                            child: todo.isCompleted ? Center(
                              child: SvgPicture.asset('assets/icons/check.svg', 
                                width: 14 * scale, height: 14 * scale,
                                  colorFilter: ColorFilter.mode(Color(0xFFFFFFFF), BlendMode.srcIn)
                                )
                              ) : SizedBox(),
                            )
                          ),
                        SizedBox(width: 15 * scale), 
                          Expanded(
                            child: Text(
                              todo.title, 
                                maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      decoration: todo.isCompleted ? TextDecoration.lineThrough :TextDecoration.none,
                                        decorationColor: Color(0xFF8993B3),
                                      fontFamily: 'InterMedium', 
                                    fontSize: 16 * scale, 
                                  color: todo.isCompleted ? Color(0xFF8993B3) : Color(0xFF353C54),
                                )
                              )
                            ),
                          Text('${todo.time.hour.toString().padLeft(2, '0')}:${todo.time.minute.toString().padLeft(2, '0')}', 
                            style: TextStyle(
                              fontFamily: 'InterMedium', 
                                fontSize: 16 * scale, 
                                  color: todo.isCompleted ? Color(0xFF8993B3) : Color(0xFF353C54))
                                )
                              ])
                            )
                          );
                        })
                      );}
                    return SizedBox();
                  })
                ])
              )
            )
          )
        )
      )
    );
  }
}
