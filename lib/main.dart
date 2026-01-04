import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:todoriverpod/home.dart';

void main(){
  runApp(
    ProviderScope(
      child: ToDoListApp(),
    )
  );
}

final taskListProvider = StateProvider<List<String>>((ref) => []);
final taskControllerProvider = StateProvider((ref) => TextEditingController());
final taskProvider = StateProvider((ref) => '');


class ToDoListApp extends StatelessWidget{
  const ToDoListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      title: 'To Do List using Riverpod',
      debugShowCheckedModeBanner: false,
    );
  }
}