import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../injection_container.dart';
import '../../domain/entities/teacher.dart';
import '../bloc/teacher_bloc.dart';
import '../bloc/teacher_event.dart';
import '../bloc/teacher_state.dart';

class TeacherBlocPage extends StatelessWidget {
  const TeacherBlocPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<TeacherBloc>()..add(const TeacherLoadRequested()),
      child: const _TeacherBlocView(),
    );
  }
}

class _TeacherBlocView extends StatelessWidget {
  const _TeacherBlocView();
  Future<void> _onRefresh(BuildContext context) async {
    final bloc = context.read<TeacherBloc>()
      ..add(const TeacherRefreshRequested());
    await bloc.stream.firstWhere((state) => !state.isRefreshing);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TeacherBloc, TeacherState>(
      listenWhen: (previous, current) =>
          current.errorMessage != null &&
          previous.errorMessage != current.errorMessage,
      listener: (context, state) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(state.errorMessage!)));
      },
      child: Scaffold(
        appBar: AppBar(
          title: BlocSelector<TeacherBloc, TeacherState, int>(
            selector: (state) => state.teachers.length,
            builder: (context, count) => Text('Giáo viên ($count)'),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => context.read<TeacherBloc>().add(
                const TeacherRefreshRequested(),
              ),
            ),
          ],
        ),
        body: BlocBuilder<TeacherBloc, TeacherState>(
          buildWhen: (previous, current) =>
              previous.status != current.status ||
              previous.teachers != current.teachers,
          builder: (context, state) {
            debugPrint('TeacherBlocPage body rebuild: ${state.status}');
            return switch (state.status) {
              TeacherStatus.initial || TeacherStatus.loading => const Center(
                child: CircularProgressIndicator(),
              ),
              TeacherStatus.failure => _ErrorView(
                onRetry: () => context.read<TeacherBloc>().add(
                  const TeacherLoadRequested(),
                ),
              ),
              TeacherStatus.empty => RefreshIndicator(
                onRefresh: () => _onRefresh(context),
                child: ListView(
                  children: const [
                    SizedBox(height: 200),
                    Center(child: Text('Chưa có giáo viên nào')),
                  ],
                ),
              ),
              TeacherStatus.success => RefreshIndicator(
                onRefresh: () => _onRefresh(context),
                child: _TeacherListView(teachers: state.teachers),
              ),
            };
          },
        ),
      ),
    );
  }
}

class _TeacherListView extends StatelessWidget {
  const _TeacherListView({required this.teachers});

  final List<Teacher> teachers;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: teachers.length,
      itemBuilder: (_, i) => ListTile(
        leading: CircleAvatar(child: Text(teachers[i].fullName[0])),
        title: Text(teachers[i].fullName),
        subtitle: Text(teachers[i].subject),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 48),
          const SizedBox(height: 8),
          const Text(TeacherBloc.errorText),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: onRetry, child: const Text('Thử lại')),
        ],
      ),
    );
  }
}
