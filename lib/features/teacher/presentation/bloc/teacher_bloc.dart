import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_teachers.dart';
import 'teacher_event.dart';
import 'teacher_state.dart';

class TeacherBloc extends Bloc<TeacherEvent, TeacherState> {
  TeacherBloc(this._getTeachers) : super(const TeacherState()) {
    on<TeacherLoadRequested>(_onLoadRequested);
    on<TeacherRefreshRequested>(_onRefreshRequested);
  }

  final GetTeachers _getTeachers;

  static const errorText = 'Không tải được danh sách giáo viên';
  Future<void> _onLoadRequested(
    TeacherLoadRequested event,
    Emitter<TeacherState> emit,
  ) async {
    if (state.status == TeacherStatus.loading) return;

    emit(state.copyWith(status: TeacherStatus.loading));
    try {
      final teachers = await _getTeachers();
      emit(
        state.copyWith(
          status: teachers.isEmpty
              ? TeacherStatus.empty
              : TeacherStatus.success,
          teachers: teachers,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: TeacherStatus.failure,
          teachers: const [],
          errorMessage: errorText,
        ),
      );
    }
  }

  Future<void> _onRefreshRequested(
    TeacherRefreshRequested event,
    Emitter<TeacherState> emit,
  ) async {
    if (state.isRefreshing || state.status == TeacherStatus.loading) return;

    emit(state.copyWith(isRefreshing: true));
    try {
      final teachers = await _getTeachers();
      emit(
        state.copyWith(
          status: teachers.isEmpty
              ? TeacherStatus.empty
              : TeacherStatus.success,
          teachers: teachers,
          isRefreshing: false,
        ),
      );
    } catch (_) {
      emit(state.copyWith(isRefreshing: false, errorMessage: errorText));
    }
  }
}
