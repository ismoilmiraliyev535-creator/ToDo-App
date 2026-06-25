// ignore_for_file: deprecated_member_use, use_full_hex_values_for_flutter_colors, sized_box_for_whitespace

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:todo_app/logic_bloc/todo_bloc.dart';
import 'package:todo_app/logic_bloc/todo_state.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;
    final scale = screenWidth / 375;

    return Scaffold(
      backgroundColor: Color(0xFFFAF7FF),
        appBar: AppBar(
          scrolledUnderElevation: 0,
            backgroundColor: Colors.transparent, 
              automaticallyImplyLeading: false, 
                title: Padding(
                  padding: EdgeInsets.only(
                    left: 0 * scale
                  ),
                child: Row(
                  children: [GestureDetector(
                    onTap: () {Navigator.pop(context);
                  },
                child: Icon(
                  Icons.arrow_back, 
                    size: 28 * scale,
                      color: Color(0xFF626E97)
                    )
                  ), 
                SizedBox(width: 96 * scale), 
                  Text('Notification', 
                    style: TextStyle(
                      fontFamily: 'InterMedium', 
                        fontSize: 18 * scale, 
                          color: Color(0xFF353C54)
                        )
                      )
                    ])
                  )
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
                    child: BlocBuilder<TodoBloc, TodoState>(
                            builder: (context, state) {
                              if (state is TodoLoaded) {
                                final today = DateTime.now();
                                final todayTodos = state.todos.where((t) {
                                return 
                                  t.time.year == today.year &&
                                  t.time.month == today.month &&
                                  t.time.day == today.day;
                                }).toList();
                                  if (todayTodos.isEmpty) {
                                    return Center(
                                      child: Text('There Are No Tasks For Today.', 
                                        style: TextStyle(
                                          fontFamily: 'InterSemiBold', 
                                            fontSize: 18 * scale,
                                              color: Color(0xFF353C54)
                                            )
                                          )
                                        );
                                      }
                                    final overallCount = todayTodos.length;
                                    final doneCount = todayTodos.where((t) => t.isCompleted).length;
                                    final notDoneCount = overallCount - doneCount;
                                    final double progressPercent  = overallCount > 0 ? doneCount / overallCount : 0.0;
              
                                    return Padding(
                                      padding: EdgeInsets.all(22.0 * scale),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [Container(
                                              width: double.infinity,
                                                padding: EdgeInsets.all(22.0 * scale),
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFFFFFFFF),
                                                  borderRadius: BorderRadius.circular(16), 
                                                boxShadow: [
                                              BoxShadow(
                                                color: Color(0xFF000000).withOpacity(0.1),
                                                spreadRadius: 0,
                                                blurRadius: 30,
                                                offset: Offset(0, 4))]
                                            ),
                                          child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      children: [Stack(
                                    alignment: Alignment.center,
                                  children: [SizedBox(
                                width: 80 * scale,
                                height: 80 * scale,
                                  child: CircularProgressIndicator(
                                    value: progressPercent,
                                    strokeWidth: 8,
                                    backgroundColor: Color(0xFFECF0FF),
                                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF8993B3)), 
                                  )
                                ),
                              Text('${(progressPercent * 100).toInt()}%',
                                style: TextStyle(
                                  fontFamily: 'InterSemiBold',
                                    color: Color(0xFF353C54), 
                                      fontSize: 18 * scale
                                    )
                                  )
                                ]),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                        Text('Overall Tasks: $overallCount', 
                          style: TextStyle(
                            fontFamily: 'InterSemiBold', 
                              fontSize: 16 * scale, 
                              color: Color(0xFF353C54)
                            )
                          ),
                        SizedBox(height: 4),
                        Text('Done: $doneCount', 
                          style: TextStyle(
                            fontFamily: 'InterMedium', 
                              fontSize: 15 * scale,  
                              color: Color(0xFF0F9D58 ) 
                            )
                          ),
                        SizedBox(height: 4),
                        Text('Waiting: $notDoneCount', 
                          style: TextStyle(
                            fontFamily: 'InterMedium', 
                              fontSize: 15 * scale, 
                              color: Color(0xFFFFBB00)
                            )
                          )
                        ]),
                      ]),
                    ),
                  SizedBox(height: 24),
                    Text('Today’s List',
                      style: TextStyle(
                        fontFamily: 'InterSemiBold', 
                          fontSize: 16 * scale, 
                            color: Color(0xFF8993B3)
                          )
                        ),
                      SizedBox(height: 12),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                            itemCount: overallCount,
                            itemBuilder: (context, index) {
                            final todo = todayTodos[index];
                              
                          return Container(
                            width: double.infinity,
                            height: 66 * scale,
                              margin: EdgeInsets.only(bottom: 10 * scale),
                              decoration: BoxDecoration(color: Color(0xFFFFFFFF),
                              borderRadius: BorderRadius.circular(12), 
                                boxShadow: [
                              BoxShadow(
                                color: Color(0xFF000000).withOpacity(0.1),
                                spreadRadius: 0,
                                blurRadius: 30,
                                offset: Offset(0, 4)
                              )
                            ]),
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: 13 * scale, 
                              right: 13 * scale
                            ),
                          child: Row(
                            mainAxisAlignment: .spaceBetween,
                              children: [Text(todo.title,
                                style: TextStyle(
                                  fontFamily: 'InterMedium', 
                                  fontSize: 16 * scale, 
                                color: todo.isCompleted ?Color(0xFF8993B3) : Color(0xFF353C54),
                              decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
                            decorationColor: Color(0xFFFF8993B3)
                          )
                        ),
                      Container(
                        width: 28 * scale, 
                        height: 28 * scale, 
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                              color: todo.isCompleted ? Colors.greenAccent : Colors.transparent,
                                border: Border.all(
                                  color: todo.isCompleted ? Colors.greenAccent : Color(0xFFFFBB00),
                                    width: 2,
                                  )
                                ),
                              child: todo.isCompleted ? Center(
                                child: SvgPicture.asset('assets/icons/check.svg', 
                                  width: 14 * scale, height: 14 * scale,
                                    colorFilter: ColorFilter.mode(Color(0xFFFFFFFF), BlendMode.srcIn)
                                  )
                                ) : null
                              )
                            ])
                          )
                        );
                      })
                    ])
                  );
                }
              return const Center(child: CircularProgressIndicator());
            })
          )
        )
      )
    );
  
  }
}