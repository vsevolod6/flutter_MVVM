import 'package:flutter/material.dart';
import 'package:kt9/src/features/tasks/presentation/task_board/task_board_screen.dart';

class StudyTasksApp extends StatelessWidget {
  const StudyTasksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KT9 Tasks',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
        useMaterial3: true,
      ),
      home: const TaskBoardScreen(),
    );
  }
}
