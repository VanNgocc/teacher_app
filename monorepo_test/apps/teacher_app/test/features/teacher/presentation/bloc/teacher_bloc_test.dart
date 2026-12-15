import 'package:bloc_test/bloc_test.dart';
import 'package:teacher_demoapp/features/teacher/domain/entities/teacher.dart';
import 'package:teacher_demoapp/features/teacher/domain/repositories/teacher_repository.dart';
import 'package:teacher_demoapp/features/teacher/domain/usecases/get_teachers.dart';
import 'package:teacher_demoapp/features/teacher/presentation/bloc/teacher_bloc.dart';
import 'package:teacher_demoapp/features/teacher/presentation/bloc/teacher_event.dart';
import 'package:teacher_demoapp/features/teacher/presentation/bloc/teacher_state.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeTeacherRepository implements TeacherRepository {
  FakeTeacherRepository({this.teachers = const [], this.shouldFail = false});

  final List<Teacher> teachers;
  final bool shouldFail;

  @override
  Future<List<Teacher>> getTeachers() async {
    if (shouldFail) throw Exception('fake error');
    return teachers;
  }
}

void main() {
  const an = Teacher(id: '1', fullName: 'An', subject: 'Toán', isActive: true);
  const binh = Teacher(
    id: '2',
    fullName: 'Bình',
    subject: 'Văn',
    isActive: true,
  );

  TeacherBloc buildBloc(FakeTeacherRepository repository) =>
      TeacherBloc(GetTeachers(repository));

  group('TeacherBloc', () {
    test('state ban đầu là initial', () {
      expect(buildBloc(FakeTeacherRepository()).state, const TeacherState());
    });

    blocTest<TeacherBloc, TeacherState>(
      'load thành công: loading -> success',
      build: () => buildBloc(FakeTeacherRepository(teachers: [an, binh])),
      act: (bloc) => bloc.add(const TeacherLoadRequested()),
      expect: () => const [
        TeacherState(status: TeacherStatus.loading),
        TeacherState(status: TeacherStatus.success, teachers: [an, binh]),
      ],
    );

    blocTest<TeacherBloc, TeacherState>(
      'load danh sách rỗng: loading -> empty',
      build: () => buildBloc(FakeTeacherRepository()),
      act: (bloc) => bloc.add(const TeacherLoadRequested()),
      expect: () => const [
        TeacherState(status: TeacherStatus.loading),
        TeacherState(status: TeacherStatus.empty),
      ],
    );

    blocTest<TeacherBloc, TeacherState>(
      'load thất bại: loading -> failure',
      build: () => buildBloc(FakeTeacherRepository(shouldFail: true)),
      act: (bloc) => bloc.add(const TeacherLoadRequested()),
      expect: () => const [
        TeacherState(status: TeacherStatus.loading),
        TeacherState(
          status: TeacherStatus.failure,
          errorMessage: TeacherBloc.errorText,
        ),
      ],
    );

    blocTest<TeacherBloc, TeacherState>(
      'retry sau khi lỗi: failure -> loading -> success',
      build: () => buildBloc(FakeTeacherRepository(teachers: [an])),
      seed: () => const TeacherState(
        status: TeacherStatus.failure,
        errorMessage: TeacherBloc.errorText,
      ),
      act: (bloc) => bloc.add(const TeacherLoadRequested()),
      expect: () => const [
        TeacherState(status: TeacherStatus.loading),
        TeacherState(status: TeacherStatus.success, teachers: [an]),
      ],
    );

    blocTest<TeacherBloc, TeacherState>(
      'refresh thành công: cập nhật danh sách mới',
      build: () => buildBloc(FakeTeacherRepository(teachers: [an, binh])),
      seed: () =>
          const TeacherState(status: TeacherStatus.success, teachers: [an]),
      act: (bloc) => bloc.add(const TeacherRefreshRequested()),
      expect: () => const [
        TeacherState(
          status: TeacherStatus.success,
          teachers: [an],
          isRefreshing: true,
        ),
        TeacherState(status: TeacherStatus.success, teachers: [an, binh]),
      ],
    );

    blocTest<TeacherBloc, TeacherState>(
      'refresh thất bại: giữ danh sách cũ và báo lỗi',
      build: () => buildBloc(FakeTeacherRepository(shouldFail: true)),
      seed: () =>
          const TeacherState(status: TeacherStatus.success, teachers: [an]),
      act: (bloc) => bloc.add(const TeacherRefreshRequested()),
      expect: () => const [
        TeacherState(
          status: TeacherStatus.success,
          teachers: [an],
          isRefreshing: true,
        ),
        TeacherState(
          status: TeacherStatus.success,
          teachers: [an],
          errorMessage: TeacherBloc.errorText,
        ),
      ],
    );
  });
}
