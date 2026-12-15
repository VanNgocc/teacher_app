import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../injection_container.dart';
import '../cubit/teacher_list_cubit.dart';
import '../cubit/teacher_list_state.dart';

class TeacherListPage extends StatelessWidget {
  const TeacherListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<TeacherListCubit>()..load(),
      child: const _TeacherListView(),
    );
  }
}

class _TeacherListView extends StatelessWidget {
  const _TeacherListView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Giáo viên')),
      body: BlocBuilder<TeacherListCubit, TeacherListState>(
        builder: (context, state) => switch (state) {
          TeacherListLoading() =>
          const Center(child: CircularProgressIndicator()),
          TeacherListSuccess(:final teachers) => ListView.builder(
            itemCount: teachers.length,
            itemBuilder: (_, i) => ListTile(
              leading: CircleAvatar(child: Text(teachers[i].fullName[0])),
              title: Text(teachers[i].fullName),
              subtitle: Text(teachers[i].subject),
            ),
          ),
          TeacherListEmpty() =>
          const Center(child: Text('Chưa có giáo viên nào')),
          TeacherListError(:final message) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(message),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => context.read<TeacherListCubit>().load(),
                  child: const Text('Thử lại'),
                ),
              ],
            ),
          ),
        },
      ),
    );
  }
}