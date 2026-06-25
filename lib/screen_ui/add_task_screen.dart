// ignore_for_file: unused_import, unused_local_variable, deprecated_member_use, unused_field, prefer_final_fields, sized_box_for_whitespace, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:todo_app/database_sqlite/sqlite.dart';
import 'package:todo_app/logic_bloc/todo_bloc.dart';
import 'package:todo_app/logic_bloc/todo_event.dart';
import 'package:todo_app/logic_bloc/todo_state.dart';
import 'package:todo_app/models_bs_logic/todo.dart';


class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreen(); 

}

class _AddTaskScreen extends State<AddTaskScreen> {

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  final TextEditingController _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  DateTime? _selectedDate;
  List<String> _categories = ['Personal', 'Work', 'Study', 'Health', 'Shopping'];
  String? _selectedCategory;
  final _focusNode = FocusNode();
  
  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;
    final scale = screenWidth / 375;
    
    return GestureDetector(onTap: () {FocusScope.of(context).unfocus();},
      child: Scaffold(backgroundColor: Color(0xFFFAF7FF), 
        floatingActionButton: GestureDetector(
          onTap: () {
                if (_controller.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Please Enter The Task Name!', 
                      style: TextStyle(
                        fontFamily: 'InterMedium', 
                          fontSize: 16 * scale, 
                            color: Color(0xFFFFFFFF))),
                              backgroundColor: Color(0xFF353C54),
                                behavior: SnackBarBehavior.floating,
                              )
                            );
                          return;
                        }
                if (_selectedDate == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Please Choose The Date!',
                      style: TextStyle(
                        fontFamily: 'InterMedium', 
                          fontSize: 16 * scale, 
                            color: Color(0xFFFFFFFF))),
                              backgroundColor: Color(0xFF353C54),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          return;
                        }
                if (_selectedCategory == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Please Choose Category!',
                    style: TextStyle(
                      fontFamily: 'InterMedium', 
                      fontSize: 16 * scale, 
                      color: Color(0xFFFFFFFF))),
                        backgroundColor: Color(0xFF353C54),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    return;
                  }
                context.read<TodoBloc>().add(
                  AddTodo(
                    Todo(
                      title: _controller.text.trim(),
                      isCompleted: false,
                      time: _selectedDate!,
                      priority: 'medium',
                      category: _selectedCategory!,
                      isArchived: false,
                    ),
                  ),
                );
              Navigator.pop(context);
            },
          child: Container(width: 140 * scale, height: 50 * scale,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
                color: Color(0xFF4D56FF),
              boxShadow: [
            BoxShadow(
              color: Color(0xFF4D56FF).withOpacity(0.5),
              blurRadius: 30,
              offset: Offset(0, 4),
            )
          ]),
        child: Center(
          child: Text('New Task', 
            style: TextStyle(
              fontFamily: 'InterMedium', 
                fontSize: 18 * scale, 
                  color: Color(0xFFFFFFFF)
                )
              )
            )
          )
        ),
      appBar: AppBar(
        automaticallyImplyLeading: false, 
          backgroundColor: Colors.transparent,
            title: Center(
              child: Text('Add Task', 
                style: TextStyle(
                  fontFamily: 'InterMedium', 
                    fontSize: 18 * scale, 
                      color: Color(0xFF353C54)
                    )
                  )
                )
              ),
            body: Column(
              children: [Padding(
                padding: EdgeInsets.only(
                  left: 300 * scale, 
                  right: 22 * scale
                ), 
              child: GestureDetector(onTap: () {Navigator.pop(context);},
                child: Container(
                  height: 56 * scale, width: 56 * scale, 
                    decoration: BoxDecoration(
                      color: Color(0xFFFAF7FF), 
                        shape: BoxShape.circle, 
                          border: Border.all(width: 2, color: Color(0xFF8993B3)
                        )
                      ), 
                    child: Center(
                      child: Transform.rotate(angle: -44.78, 
                        child: SvgPicture.asset('assets/icons/plus.svg', 
                          width: 22 * scale, height: 22 * scale,
                            colorFilter: ColorFilter.mode(Color(0xFF353C54), BlendMode.srcIn)
                          )
                        )
                      )
                    )
                  )
                ),
              SizedBox(height: 200 * scale,),
                Padding(padding: EdgeInsets.only(
                  left: 22 * scale, 
                  right: 22 * scale
                ), 
              child: TextField(
                focusNode: _focusNode,
                  controller: _controller,
                    onChanged: (value) => setState(() {}), 
                      cursorColor: Color(0xFF626E97),
                        style: TextStyle(
                          fontFamily: 'InterMedium', 
                            fontSize: 18 * scale, 
                              color: Color(0xFF626E97)
                            ),
                          decoration: InputDecoration(
                            hintText: 'Enter The New Task',
                              hintStyle: TextStyle(
                                fontFamily: 'InterMedium',
                                color: Color(0xFF8993B3),
                              fontSize: 18 * scale,
                            ),
                          border: InputBorder.none,
                            suffixIcon: _controller.text.isNotEmpty
                              ? GestureDetector(onTap: () => setState(() => _controller.clear()),
                                child: Icon(Icons.close, size: 28 * scale, color: Color(0xFF626E97)),
                              ) : null, 
                            )
                          )
                        ),
                      SizedBox(height: 20 * scale),
                        Padding(padding: EdgeInsets.only(
                          left: 22 * scale, 
                          right: 22 * scale
                        ), 
                      child: Row(children: [
                        GestureDetector(onTap: () async {FocusScope.of(context).unfocus();
                          _focusNode.unfocus();
                            final pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2100),
                          );
                        if (pickedDate != null && mounted) {
                            _focusNode.unfocus();
                            final pickedTime = await showTimePicker(
                            context: context, 
                            initialTime: TimeOfDay.now()
                          );
                        if (pickedTime != null && mounted) {
                          setState(() {
                            _selectedDate = DateTime(
                            pickedDate.year,
                            pickedDate.month,
                            pickedDate.day,
                            pickedTime.hour,
                            pickedTime.minute,
                          );
                        });
                      }
                    }
                  },
                child: IntrinsicWidth(
                  child: Container(height: 50 * scale,
                    decoration: BoxDecoration(
                      color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(22),
                          border: Border.all(width: 2, color: Color(0xFF000000).withOpacity(0.15))
                        ),
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 16 * scale, 
                          right: 16 * scale
                        ),
                      child: Row(
                        children: [SvgPicture.asset('assets/icons/add_appointment.svg', 
                          width: 22 * scale, height: 22 * scale,
                            colorFilter: ColorFilter.mode(Color(0xFF8993B3), BlendMode.srcIn)
                          ),
                        SizedBox(width: 11 * scale),
                          Text(_selectedDate == null ? 'Today' 
                            : '${_selectedDate!.day}/${_selectedDate!.month} ${_selectedDate!.hour}:${_selectedDate!.minute.toString().padLeft(2, '0')}',
                              style: TextStyle(
                                fontFamily: 'InterMedium', 
                                  fontSize: 15 * scale, 
                                    color: Color(0xFF8993B3)
                                  )
                                )
                              ])
                            )
                          )
                        )
                      ),
                    SizedBox(width: 18 * scale), 
                      PopupMenuButton<String>(
                        initialValue: _selectedCategory,
                        onSelected: (value) => setState(() => _selectedCategory = value),
                        itemBuilder: (context) => _categories.map((category) =>
                      PopupMenuItem<String>(
                        value: category,
                          child: Text(category, 
                            style: TextStyle(
                              fontFamily: 'InterSemiBold', 
                                fontSize: 16 * scale, 
                                  color: Color(0xFF353C54)
                                )
                              )
                            )
                          ).toList(),
                        child: IntrinsicWidth(
                          child: Container(height: 50 * scale,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                                shape: BoxShape.rectangle, 
                                  color: Color(0xFFFFFFFF),
                                    border: Border.all(width: 2, color: Color(0xFF000000).withOpacity(0.15)
                                  )
                                ), 
                              child: Center(
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    left: 12 * scale, 
                                    right: 12 * scale
                                  ),
                                child: Text(_selectedCategory ?? 'Category', 
                                  style: TextStyle(
                                    fontFamily: 'InterMedium', 
                                      fontSize: 16 * scale, 
                                        color: Color(0xFF8993B3)
                                      )
                                    )
                                  )
                                )
                              )
                            )
                          )
                        ])
                      )
                    ])
                  )
                );
  }
}