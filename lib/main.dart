import 'package:api_class_bloc/bloc/todo_cubit.dart';
import 'package:api_class_bloc/screens/todo_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/Police/bloc/police_station_cubit.dart';
import 'features/Police/screen/create_police_station.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MultiBlocProvider(
        providers: [

          BlocProvider(create: (_) => TodoCubit()..fetchTododata()),
          BlocProvider(create: (_) => PoliceStstionCubit()),


        ],
        child: CreatePoliceStation(),
      ),
    );
  }
}
