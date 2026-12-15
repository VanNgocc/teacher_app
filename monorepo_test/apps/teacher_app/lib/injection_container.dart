// injection_container.dart
import 'package:get_it/get_it.dart';
import 'features/teacher/data/datasources/teacher_remote_datasource.dart';
import 'features/teacher/data/repositories/teacher_repository_impl.dart';
import 'features/teacher/domain/repositories/teacher_repository.dart';
import 'features/teacher/domain/usecases/get_teachers.dart';
import 'features/teacher/presentation/cubit/teacher_list_cubit.dart';
import 'features/teacher/presentation/bloc/teacher_bloc.dart';

final sl = GetIt.instance;

void setupDependencies() {
  sl.registerLazySingleton<TeacherRemoteDataSource>(
    () => FakeTeacherRemoteDataSource(scenario: FakeScenario.flaky),
  );

  sl.registerLazySingleton<TeacherRepository>(
    () => TeacherRepositoryImpl(sl()),
  );

  sl.registerLazySingleton(() => GetTeachers(sl()));

  sl.registerFactory(() => TeacherListCubit(sl()));

  sl.registerFactory(() => TeacherBloc(sl()));
}
