import '../../domain/entities/teacher.dart';
import '../../domain/repositories/teacher_repository.dart';
import '../datasources/teacher_remote_datasource.dart';

class TeacherRepositoryImpl implements TeacherRepository {
  final TeacherRemoteDataSource remote;
  const TeacherRepositoryImpl(this.remote);

  @override
  Future<List<Teacher>> getTeachers() async {
    final models = await remote.fetchTeachers();
    return models.map((m) => m.toEntity()).toList();   // trả về Entity, không lộ DTO
  }
}