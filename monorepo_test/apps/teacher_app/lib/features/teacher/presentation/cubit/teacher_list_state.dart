import 'package:equatable/equatable.dart';
import '../../domain/entities/teacher.dart';

sealed class TeacherListState extends Equatable {
  const TeacherListState();
  @override
  List<Object?> get props => [];
}

class TeacherListLoading extends TeacherListState {
  const TeacherListLoading();
}

class TeacherListSuccess extends TeacherListState {
  final List<Teacher> teachers;
  const TeacherListSuccess(this.teachers);
  @override
  List<Object?> get props => [teachers];
}

class TeacherListEmpty extends TeacherListState {
  const TeacherListEmpty();
}

class TeacherListError extends TeacherListState {
  final String message;
  const TeacherListError(this.message);
  @override
  List<Object?> get props => [message];
}