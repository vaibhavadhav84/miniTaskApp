import 'package:flutter/material.dart';
import 'package:mini_task_app/providers/task_provider.dart';
import 'package:mini_task_app/repositories/task_repository.dart';
import 'package:mini_task_app/screens/task_list_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = TaskRepository();
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => TaskProvider(repo))],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Mini Tasks',
        theme: ThemeData(primarySwatch: Colors.indigo),
        home: const TaskListScreen(),
      ),
    );
  }
}
