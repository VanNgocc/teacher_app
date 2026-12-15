import 'package:flutter/material.dart';

import 'features/teacher/presentation/pages/counter_bloc_page.dart';
import 'features/teacher/presentation/pages/counter_cubit_page.dart';
import 'features/teacher/presentation/pages/teacher_list_page.dart';
import 'features/teacher/presentation/pages/teacher_bloc_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  static const _pages = <Widget>[
    TeacherBlocPage(), // có thể thay TeacherListPage(), để test
    CounterCubitPage(),
    CounterBlocPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people),
            label: 'Giáo viên',
          ),
          NavigationDestination(
            icon: Icon(Icons.exposure_plus_1),
            label: 'Cubit',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_tree_outlined),
            selectedIcon: Icon(Icons.account_tree),
            label: 'Bloc',
          ),
        ],
      ),
    );
  }
}
