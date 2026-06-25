// ignore_for_file: unused_import, deprecated_member_use, unused_field, curly_braces_in_flow_control_structures, unnecessary_underscores, use_build_context_synchronously, sort_child_properties_last

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:image_picker/image_picker.dart';
import 'package:todo_app/logic_bloc/todo_bloc.dart';
import 'package:todo_app/logic_bloc/todo_state.dart';
import 'package:todo_app/models_bs_logic/todo.dart';
import 'package:todo_app/models_bs_logic/usermodel.dart';
import 'package:todo_app/core/userservice.dart';
import 'package:todo_app/screen_ui/fun_screen.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key, required this.drawerController});

  final ZoomDrawerController drawerController;

  @override
  State<MenuScreen> createState() => _MenuScreen();

}

class _MenuScreen extends State<MenuScreen> {
  
  UserModel? _user;

  final TextEditingController _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  
  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final user = await UserService().getUser();
    if (mounted) {  
      setState(() => _user = user);
    }
  }

  double _getFontSize(String text, double scale) {
    if (text.length <= 8) return 40 * scale;
    if (text.length <= 10) return 34 * scale;
    if (text.length <= 12) return 24 * scale;
    return 18;
  }

  Future<void> _showNameDialog(BuildContext context, double scale) async {
    _controller.text = _user?.name ?? ''; 
    await showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      //barrierColor: Colors.black54,
      transitionDuration: Duration(milliseconds: 400),
      pageBuilder: (context, anim1, anim2) => Container(),
      transitionBuilder: (context, anim1, anim2, child) {
        final curved = CurvedAnimation(
          parent: anim1,
          curve: Curves.easeOutCubic,
        );
      return SlideTransition(
        position: Tween<Offset>(
          begin: Offset(0, 1),
          end: Offset(0, 0),
        ).animate(curved),
          child: FadeTransition(
            opacity: curved,
            child: AlertDialog(
            backgroundColor: Color(0xFF10224C),
            shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22 * scale),
          ),
        title: Text('Your Name', 
          style: TextStyle(
            fontFamily: 'InterMedium', 
              fontSize: 16 * scale, color: Color(0xFFFFFFFF)
            ),
          ),
        content: Form(key: _formKey,
          child: TextFormField(
            cursorColor: Color(0xFFFFFFFF),
            controller: _controller,
              style: TextStyle(fontFamily: 'InterMedium', fontSize: 16 * scale, color: Color(0xFFFFFFFF)),
              decoration: InputDecoration(
                hintText: 'Enter Your Name',
                hintStyle: TextStyle(fontFamily: 'InterMedium', fontSize: 16 * scale, color: Color(0xFF8993B3)),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(width: 2 * scale,
                        color: Color(0xFF8993B3)),
                      ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(width: 2 * scale,
                          color: Color(0xFF8993B3)),
                        ),
                      errorStyle: TextStyle(
                        fontFamily: 'InterSemiBold', 
                          fontSize: 12, 
                            color: Colors.red, 
                          fontWeight: FontWeight.bold
                        ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12), 
                          borderSide: BorderSide(
                            color: Colors.red, 
                          width: 2
                        )
                      ), 
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12), 
                        borderSide: BorderSide(
                          color: Colors.red, 
                        width: 2
                      )
                    )
                  ), 
                validator: (value) { 
                  if (value == null || value.isEmpty) 
                    return 'Write The Name'; 

                  if (value.trim().length < 3) {
                    return 'The Name Must Be At Least 3 Characters Long';
                  }

                  if (value.trim().length > 20) {
                    return 'The Name Must Not Exceed 20 Characters.';
                  }
                    return null; 
                  }
                )
              ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                  child: Text('Cancel', 
                    style: TextStyle(
                      fontFamily: 'InterMedium', 
                        fontSize: 16 * scale, color: Color(0xFFFFFFFF)
                      )
                    ),
                  ),
              TextButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final user = UserModel(
                      name: _controller.text.trim(),
                      photo: _user?.photo,
                    );
                  await UserService().saveUser(user); 
                    if (mounted) setState(() => _user = user);
                      Navigator.pop(context);
                    }  
                  },
                child: Text('Save', 
                  style: TextStyle(
                    fontFamily: 'InterMedium', 
                      fontSize: 16 * scale, 
                        color: Color(0xFFFFFFFF)
                      )
                    )
                  )
                ])
              )
            );
          }
        );
      }

  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;
    final scale = screenWidth / 375;
    
    return Scaffold(backgroundColor: Color(0xFF10224C), 
      body: SafeArea(
        child: SingleChildScrollView(child: 
        Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [Padding(padding: EdgeInsets.only(
            top: 70 * scale, 
            left: 200 * scale
          ), 
        child: Container(
          width: 50 * scale, height: 50 * scale, 
            decoration: BoxDecoration(color: Color(0xFF10224C),
              border: Border.all(width: 2, color: Color(0xFF8993B3)),
                shape: BoxShape.circle
              ), 
            child: IconButton(onPressed: () => widget.drawerController.toggle?.call(), 
              icon: SvgPicture.asset('assets/icons/left_arrow.svg',  
                width: 16 * scale, height: 16 * scale, 
                  colorFilter: ColorFilter.mode(Color(0xFFFFFFFF), BlendMode.srcIn),
                )
              ),
            )
          ),
        Padding(padding: EdgeInsets.only(
          left: 22 * scale
        ),
      child: GestureDetector(onTap: () async {
        final picker = ImagePicker();
        final picked = await picker.pickImage(source: ImageSource.gallery);

        if (picked != null) {
          final user = UserModel(
            name: _user?.name,
            photo: picked.path
          );
        await UserService().saveUser(user);
          if (mounted) setState(() => _user = user);
        }
      }, 
    child: Container(
      width: 80 * scale,
        height: 80 * scale,
          decoration: BoxDecoration(
            color: Color(0xFF1E3A6E),
              shape: BoxShape.circle,
            ),
          child: _user?.photo != null
            ? ClipOval(child: Image.file(File(_user!.photo!), fit: BoxFit.cover))
              : Icon(Icons.person, color: Color(0xFF8993B3), size: 32),
            ),
          )
        ),
      SizedBox(height: 20 * scale),
        Padding(padding: EdgeInsets.only(
          left: 22 * scale
        ), 
      child: GestureDetector(onTap: () => _showNameDialog(context, scale),
        child: _user?.name != null && _user!.name!.isNotEmpty
          ? Text(_user!.name!, 
              style: TextStyle(
                fontFamily: 'InterSemiBold', 
                  fontSize: _getFontSize(_user!.name!, scale),
                    color: Color(0xFFFFFFFF)
                  )
                ) : Text('No Name',
                    style: TextStyle(
                      fontFamily: 'InterSemiBold', 
                        fontSize: 40 * scale, 
                          color: Color(0xFFFFFFFF)
                        )
                      )
                    )
                  ),
                SizedBox(height: 12 * scale),
                  Padding(padding: EdgeInsets.only(
                    left: 6 * scale
                  ), 
                child: ListTile(
                  leading: GestureDetector(onTap: () {
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) => FunScreen()
                    )
                  );
                },  
              child: SvgPicture.asset('assets/icons/settings.svg', 
                width: 28 * scale, height: 28 * scale,
                  colorFilter: ColorFilter.mode(Color(0xFFFFFFFF), BlendMode.srcIn)
                )
              ),
            title: Text('Settings', 
              style: TextStyle(
                fontFamily: 'InterMeduim', 
                  fontSize: 16 * scale, 
                    color: Color(0xFFFFFFFF)
                  )
                )
              )
            ),
          SizedBox(height: 180 * scale),
            Padding(padding: EdgeInsets.only(
              left: 90 * scale
            ),
          child: Text('Reminder', 
            style: TextStyle(
              fontFamily: 'InterSemiBold',  
                fontSize: 20 * scale, 
                  color: Color(0xFFFFFFFF)
                )
              )
            ),
          Padding(padding: EdgeInsets.only(
            left: 60 * scale
          ), 
        child: Text('If You Scroll Insted Of Press Menu Icon You Might Get Better Thrill', 
          maxLines: 10,
            style: TextStyle(
              fontFamily: 'InterMedium',  
                fontSize: 14 * scale, 
                  color: Color(0xFFFFFFFF)
                )
              )
            ),
        ]),
      )
    )
  );
          
  }
}