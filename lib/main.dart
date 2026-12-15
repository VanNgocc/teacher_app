import 'package:flutter/material.dart';
import 'injection_container.dart';
import 'features/teacher/presentation/pages/teacher_list_page.dart';

void main() {
  setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: TeacherListPage(),
  );
}