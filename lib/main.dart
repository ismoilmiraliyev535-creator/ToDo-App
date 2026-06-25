// ignore_for_file: unused_import, prefer_const_constructors_in_immutables

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:todo_app/core/notification.dart';
import 'package:todo_app/database_sqlite/sqlite.dart';
import 'package:todo_app/logic_bloc/todo_event.dart';
import 'package:todo_app/screen_ui/home_screen.dart';
import 'package:todo_app/logic_bloc/todo_bloc.dart';
import 'package:todo_app/servecie/api_service.dart';
import 'package:todo_app/screen_ui/menu_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService().init();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _drawerController = ZoomDrawerController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TodoBloc(
        TodoRepositoryImpl(LocalDatasource()),
      )..add(FetchTodos()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: Color(0xFF10224C),
        ),
        home: Builder(
          builder: (context) => Scaffold(
            body: ZoomDrawer(
              controller: _drawerController,
              menuScreen: MenuScreen(drawerController: _drawerController),
              mainScreen: HomeScreen(drawerController: _drawerController),
              style: DrawerStyle.style3,
              borderRadius: 50,
              showShadow: false,
              angle: 0,
              slideWidth: MediaQuery.of(context).size.width * 0.80,
              duration: Duration(microseconds: 300),
              mainScreenScale: 0.10,
            ),
          ),
        ),
      ),
    );
  }
}
