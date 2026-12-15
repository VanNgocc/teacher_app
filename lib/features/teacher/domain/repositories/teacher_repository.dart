import '../entities/teacher.dart';

abstract class TeacherRepository {
  Future<List<Teacher>> getTeachers();
}