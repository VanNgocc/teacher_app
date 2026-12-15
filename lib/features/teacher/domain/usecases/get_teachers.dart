import '../entities/teacher.dart';
import '../repositories/teacher_repository.dart';

class GetTeachers {
  final TeacherRepository repository;
  const GetTeachers(this.repository);

  Future<List<Teacher>> call() async {
    final teachers = await repository.getTeachers();
    final active = teachers.where((t) => t.isActive).toList()
      ..sort((a, b) => a.fullName.compareTo(b.fullName));
    return active;
  }
}