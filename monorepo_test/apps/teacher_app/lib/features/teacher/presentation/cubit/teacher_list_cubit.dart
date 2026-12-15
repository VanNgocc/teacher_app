import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_teachers.dart';
import 'teacher_list_state.dart';

class TeacherListCubit extends Cubit<TeacherListState> {
  final GetTeachers getTeachers;
  TeacherListCubit(this.getTeachers) : super(const TeacherListLoading());

  Future<void> load() async {
    emit(const TeacherListLoading());
    try {
      final teachers = await getTeachers();
      if (isClosed) return;
      emit(teachers.isEmpty
          ? const TeacherListEmpty()
          : TeacherListSuccess(teachers));
    } catch (_) {
      if (isClosed) return;
      emit(const TeacherListError('Không tải được danh sách giáo viên'));
    }
  }
}