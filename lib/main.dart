import 'package:flutter/material.dart';
import 'package:pocket_task_project/core/theme/app_theme.dart';
import 'package:pocket_task_project/data/repository/task_repository.dart';
import 'package:pocket_task_project/view/screens/task_screen.dart';
import 'package:pocket_task_project/view_model/task_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TaskViewModel(TaskRepository())),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme, // Light Theme
      darkTheme: AppTheme.darkTheme, // Dark Theme
      themeMode: ThemeMode.system, // auto switch based on system
      home: const TaskScreen(),
    );
  }
}
