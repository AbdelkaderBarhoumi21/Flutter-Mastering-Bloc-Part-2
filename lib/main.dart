import 'package:bloc_mastering/bloc/post_bloc.dart';
import 'package:bloc_mastering/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Course Bloc",
        home: HomePage(),
      ),
    );
  }
}
