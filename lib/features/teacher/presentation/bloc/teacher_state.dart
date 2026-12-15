import 'package:equatable/equatable.dart';

import '../../domain/entities/teacher.dart';

enum TeacherStatus { initial, loading, success, empty, failure }

class TeacherState extends Equatable {
  final TeacherStatus status;
  final List<Teacher> teachers;
  final bool isRefreshing;

  final String? errorMessage;

  const TeacherState({
    this.status = TeacherStatus.initial,
    this.teachers = const [],
    this.isRefreshing = false,
    this.errorMessage,
  });

  @override
  List<Object?> get props => [status, teachers, isRefreshing, errorMessage];

  TeacherState copyWith({
    TeacherStatus? status,
    List<Teacher>? teachers,
    bool? isRefreshing,
    String? errorMessage,
  }) {
    return TeacherState(
      status: status ?? this.status,
      teachers: teachers ?? this.teachers,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      errorMessage: errorMessage,
    );
  }
}
